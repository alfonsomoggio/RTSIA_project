%% build_cl_10k.m
% Anello chiuso  set-point -> MPC_DUT -> plant  @ 10000 Hz (script standalone).
% Modello a rate singola Ts = 1/Fs (FixedStepDiscrete): e' la rate a cui gira l'ARM nel
% software interface model (Monitor & Tune). In HW un passo del DUT = 1 ciclo del clock
% dell'IP core (100 MHz, impostato nel Workflow Advisor): il job di controllo dura pochi
% cicli di clock dentro un singolo periodo Ts dell'ARM.
% Scheduling auto-temporizzato: un nuovo job parte quando busy = 0 (in HW: ogni passo
% ARM; in simulazione: appena il DUT ha finito). Plant, riferimento e logger avanzano una
% volta per job, quindi la sequenza dell'anello chiuso e' identica in simulazione e su FPGA.
% Uscita: modello mpc_cl_10k.slx + mpc_cl_10k_results.mat
clear; clc;

%% Parametri
Fs     = 10000;         % frequenza di controllo [Hz]
Ts     = 1e-4;         % periodo di controllo [s] = rate del modello / dell'ARM
T_clk  = 1e-8;         % clock IP core 100 MHz (solo HW)
N_NOM  = 10000;       % budget di cicli di clock per periodo (Ts / T_clk)
N_JOBS = 300;      % job simulati (0.03 s di anello chiuso)
K_STEP = 50;      % job del gradino di riferimento (t = 0.005 s)
mdl    = 'mpc_cl_10k';
dut    = [mdl '/MPC_DUT'];
D      = get_embedded_data_10k();
NREG   = size(D.H,3);
T_stop = N_JOBS*(NREG+2)*Ts;   % in simulazione un job dura al piu' NREG+1 passi
ts     = sprintf('%.17g',Ts);

%% Modello vuoto
bdclose(mdl);
if exist([mdl '.slx'],'file'), delete([mdl '.slx']); end
new_system(mdl); load_system(mdl);

%% 1. Solver e target (ERT ARM64 + HDL NativeFloatingPoint + IP core ZCU102)
set_param(mdl,'SystemTargetFile','ert.tlc');
hdlsetup(mdl);
set_param(mdl, ...
    'SolverType','Fixed-step', 'Solver','FixedStepDiscrete', ...
    'FixedStep',ts, 'StopTime',sprintf('%.17g',T_stop), ...
    'EnableMultiTasking','off', ...
    'ExtModeTrigDuration',ceil(T_stop/Ts)+10, ... % buffer External mode >= T_stop/Ts: altrimenti To Workspace/Scope tengono solo l'ultimo buffer
    'ProdHWDeviceType','ARM Compatible->ARM 64-bit (LP64)');
hdlset_param(mdl, ...
    'HDLSubsystem',dut, ...
    'FloatingPointTargetConfiguration',hdlcoder.createFloatingPointTargetConfig('NativeFloatingPoint'), ...
    'Oversampling',1, 'TargetLanguage','VHDL', ...
    'SynthesisTool','Xilinx Vivado', 'SynthesisToolChipFamily','Zynq UltraScale+', ...
    'SynthesisToolDeviceName','xczu9eg-ffvb1156-2-e', 'TargetFrequency',100, ...
    'Workflow','IP Core Generation', ...
    'TargetPlatform','Xilinx Zynq UltraScale+ MPSoC ZCU102 Evaluation Kit', ...
    'ReferenceDesign','Default system', 'ProjectFolder','hdl_prj');

%% Parametri EMPC nel ModelWorkspace (single)
mws = get_param(mdl,'ModelWorkspace');
assignin(mws,'H',single(D.H));
assignin(mws,'K',single(D.K));
assignin(mws,'F',single(D.F));
assignin(mws,'G',single(D.G));

%% 2. Black box MPC_DUT (sottosistema atomico, rate Ts = 1 ciclo di clock in HW)
add_block('simulink/Ports & Subsystems/Subsystem',dut,'Position',[420 80 560 280]);
delete_line(dut,'In1/1','Out1/1'); delete_block([dut '/In1']); delete_block([dut '/Out1']);
% MinAlgLoopOccurrences: nel software interface model separa letture AXI (uscite) e
% scritture AXI (ingressi) -> nessun anello algebrico, letture prima delle scritture.
set_param(dut,'TreatAsAtomicUnit','on','MinAlgLoopOccurrences','on');

% start per ultimo: il software interface model scrive i registri AXI4-Lite in ordine di
% porta, quindi theta e' gia' aggiornato quando il toggle di start avvia il job.
in_names  = {'r','x1','x2','u_prev','start'};
in_types  = {'single','single','single','single','boolean'};
out_names = {'u','region_idx','busy','exec_cycles'};
axi_addr  = 256;   % mappa AXI4-Lite: x"100", x"104", ...
for i = 1:numel(in_names)
    p = [dut '/' in_names{i}];
    add_block('simulink/Sources/In1',p, 'Position',[40 40+50*i 70 54+50*i], ...
        'OutDataTypeStr',in_types{i}, 'SampleTime',ts);
    hdlset_param(p,'IOInterface','AXI4-Lite','IOInterfaceMapping',sprintf('x"%X"',axi_addr));
    axi_addr = axi_addr + 4;
end
for i = 1:numel(out_names)
    p = [dut '/' out_names{i}];
    add_block('simulink/Sinks/Out1',p, 'Position',[420 70+60*i 450 84+60*i]);
    hdlset_param(p,'IOInterface','AXI4-Lite','IOInterfaceMapping',sprintf('x"%X"',axi_addr));
    axi_addr = axi_addr + 4;
end

core = [dut '/mpc_core'];
add_block('simulink/User-Defined Functions/MATLAB Function',core,'Position',[180 60 320 300]);
ch = find(sfroot,'-isa','Stateflow.EMChart','Path',core);
ch.Script = strjoin({ ...
'function [u, region_idx, busy, exec_cycles] = mpc_core(r, x1, x2, u_prev, start, H, K, F, G)'
'%#codegen'
'% 1 passo = 1 ciclo di clock dell''IP core. Job avviato da ogni cambio di start (toggle:'
'% il registro AXI4-Lite resta a livello tra due scritture dell''ARM).'
'% Point location sequenziale con early-exit, 1 regione per ciclo.'
'% theta = [x1; x2; r; u_prev],  regione i: H(:,:,i)*theta <= K(:,i),  u = F(:,i)''*theta + G(i)'
'% Uscite Moore (registri): nessun feedthrough diretto -> u puo'' tornare su u_prev.'
'% Il contatore scan_idx avanza senza dipendere dai risultati floating point: nessun'
'% operatore NFP in un loop di feedback (delay balancing OK, latenza assorbita a valle).'
'% exec_cycles = cicli dal fronte di start a u valido in uscita (contati in HW);'
'% su FPGA va sommata la latenza costante del pipeline NFP (hdl_latency_cycles).'
'NREG = uint16(size(H,3));'
'persistent start_d busy_reg scan_on scan_idx theta_reg u_reg reg_reg cnt cyc_reg'
'if isempty(busy_reg)'
'    start_d   = false;'
'    busy_reg  = false;'
'    scan_on   = false;'
'    scan_idx  = uint16(1);'
'    theta_reg = zeros(4,1,''single'');'
'    u_reg     = single(0);'
'    reg_reg   = uint16(0);'
'    cnt       = uint32(0);'
'    cyc_reg   = uint32(0);'
'end'
'% Uscite = stato dei registri'
'u           = u_reg;'
'region_idx  = reg_reg;'
'busy        = busy_reg;'
'exec_cycles = cyc_reg;'
'% Datapath feedforward: registri -> NFP -> hit / u_cand'
'hit    = all(H(:,:,scan_idx) * theta_reg <= K(:,scan_idx));'
'u_cand = min(max(F(:,scan_idx)'' * theta_reg + G(scan_idx), single(-150)), single(150));'
'go      = xor(start, start_d);'
'start_d = start;'
'if go'
'    theta_reg = [x1; x2; r; u_prev];'
'    scan_idx  = uint16(1);'
'    scan_on   = true;'
'    busy_reg  = true;'
'    cnt       = uint32(0);'
'else'
'    % FSM di uscita: early-exit al primo hit (i risultati NFP entrano solo qui)'
'    if busy_reg'
'        cnt = cnt + uint32(1);'
'        if scan_on && hit'
'            u_reg    = u_cand;'
'            reg_reg  = scan_idx;'
'            busy_reg = false;'
'            cyc_reg  = cnt + uint32(1);'
'        elseif scan_idx >= NREG'
'            reg_reg  = uint16(0);   % nessuna regione: mantiene l''ultimo u'
'            busy_reg = false;'
'            cyc_reg  = cnt + uint32(1);'
'        end'
'    end'
'    % Contatore di scansione: solo logica intera'
'    if scan_on'
'        if scan_idx >= NREG'
'            scan_on = false;'
'        else'
'            scan_idx = scan_idx + uint16(1);'
'        end'
'    end'
'end'
'end'}, newline);
ch.AllowDirectFeedthrough = false;
hdlset_param(core,'LoopOptimization','Unrolling');   % prodotti vettoriali in parallelo
for p = {'H','K','F','G'}
    dd = ch.find('-isa','Stateflow.Data','Name',p{1});
    dd.Scope   = 'Parameter';
    dd.Tunable = false;
end

for i = 1:numel(in_names),  add_line(dut,[in_names{i} '/1'],['mpc_core/' num2str(i)]); end
for i = 1:numel(out_names), add_line(dut,['mpc_core/' num2str(i)],[out_names{i} '/1']); end

%% 3. Anello chiuso esterno (gira sull'ARM nel software interface model)
% Gen_start: nuovo job quando il DUT non e' busy -> start cambia (toggle), new_job = 1
add_block('simulink/User-Defined Functions/MATLAB Function',[mdl '/Gen_start'],'Position',[80 30 180 80]);
cg = find(sfroot,'-isa','Stateflow.EMChart','Path',[mdl '/Gen_start']);
cg.Script = strjoin({ ...
'function [start, new_job] = Gen_start(busy)'
'persistent tog'
'if isempty(tog), tog = false; end'
'new_job = ~busy;'
'if new_job, tog = ~tog; end'
'start = tog;'
'end'}, newline);

% Step_r: gradino 0 -> 0.01 al job K_STEP (t = K_STEP*Ts)
add_block('simulink/User-Defined Functions/MATLAB Function',[mdl '/Step_r'],'Position',[80 110 180 150]);
cr = find(sfroot,'-isa','Stateflow.EMChart','Path',[mdl '/Step_r']);
cr.Script = strjoin({ ...
'function r = Step_r(new_job)'
'persistent k r_reg'
'if isempty(k), k = uint32(0); r_reg = single(0); end'
'if new_job'
sprintf('    if k >= uint32(%d), r_reg = single(0.01); end', K_STEP)
'    k = k + uint32(1);'
'end'
'r = r_reg;'
'end'}, newline);

% Plant_HIL: sottosistema abilitato da new_job (un passo di plant per job).
% Uscita = stato aggiornato x(k) = A*x(k-1) + B*u(k-1)  (C = A, D = B)
plant = [mdl '/Plant_HIL'];
add_block('simulink/Ports & Subsystems/Enabled Subsystem',plant,'Position',[420 340 540 420]);
delete_line(plant,'In1/1','Out1/1'); delete_block([plant '/In1']); delete_block([plant '/Out1']);
add_block('simulink/Sources/In1',[plant '/u'],'Position',[40 100 70 114]);
add_block('simulink/Discrete/Discrete State-Space',[plant '/Plant_SS'],'Position',[130 85 230 130], ...
    'A',mat2str(D.A,17),'B',mat2str(D.B,17),'C',mat2str(D.A,17),'D',mat2str(D.B,17), ...
    'InitialCondition','[0;0]','SampleTime','-1');
add_block('simulink/Signal Routing/Demux',[plant '/Demux'],'Position',[280 80 285 135],'Outputs','2');
add_block('simulink/Sinks/Out1',[plant '/x1'],'Position',[340 85 370 99]);
add_block('simulink/Sinks/Out1',[plant '/x2'],'Position',[340 115 370 129]);
add_block('simulink/Sinks/Out1',[plant '/u_prev'],'Position',[340 165 370 179]);   % u applicato (tenuto)
add_line(plant,'u/1','u_prev/1');
add_line(plant,'u/1','Plant_SS/1');
add_line(plant,'Plant_SS/1','Demux/1');
add_line(plant,'Demux/1','x1/1');
add_line(plant,'Demux/2','x2/1');

% Logger: un campione per job (abilitato da new_job).
% Al job k registra y(k), r(k) e i risultati del job k-1 (riallineati nella sezione 5).
logs = {'exec_cycles_array','u_array','y_array','r_array'};
logger = [mdl '/Logger'];
add_block('simulink/Ports & Subsystems/Enabled Subsystem',logger,'Position',[900 240 1000 420]);
delete_line(logger,'In1/1','Out1/1'); delete_block([logger '/In1']); delete_block([logger '/Out1']);
for i = 1:numel(logs)
    add_block('simulink/Sources/In1',[logger '/in_' logs{i}],'Position',[40 40+50*i 70 54+50*i]);
    add_block('simulink/Sinks/To Workspace',[logger '/' logs{i}],'Position',[150 35+50*i 240 60+50*i], ...
        'VariableName',logs{i},'SaveFormat','Array','SampleTime','-1','MaxDataPoints','inf');
    add_line(logger,['in_' logs{i} '/1'],[logs{i} '/1']);
end

% Scope a 3 tracce: [r, y], u, exec_cycles
add_block('simulink/Signal Routing/Mux',[mdl '/Mux_ry'],'Position',[820 40 825 90],'Inputs','2');
add_block('simulink/Sinks/Scope',[mdl '/Scope_ClosedLoop'],'Position',[900 40 940 160], ...
    'NumInputPorts','3');

% Collegamenti
add_line(mdl,'Step_r/1','MPC_DUT/1','autorouting','smart');
add_line(mdl,'Plant_HIL/1','MPC_DUT/2','autorouting','smart');
add_line(mdl,'Plant_HIL/2','MPC_DUT/3','autorouting','smart');
add_line(mdl,'Plant_HIL/3','MPC_DUT/4','autorouting','smart');  % u_prev = u applicato al plant
add_line(mdl,'Gen_start/1','MPC_DUT/5','autorouting','smart');
add_line(mdl,'MPC_DUT/1','Plant_HIL/1','autorouting','smart');
add_line(mdl,'MPC_DUT/3','Gen_start/1','autorouting','smart');
add_line(mdl,'Gen_start/2','Step_r/1','autorouting','smart');
add_line(mdl,'Gen_start/2','Plant_HIL/Enable','autorouting','smart');
add_line(mdl,'Gen_start/2','Logger/Enable','autorouting','smart');
add_line(mdl,'Step_r/1','Mux_ry/1','autorouting','smart');
add_line(mdl,'Plant_HIL/1','Mux_ry/2','autorouting','smart');
add_line(mdl,'Mux_ry/1','Scope_ClosedLoop/1','autorouting','smart');
add_line(mdl,'MPC_DUT/1','Scope_ClosedLoop/2','autorouting','smart');
add_line(mdl,'MPC_DUT/4','Scope_ClosedLoop/3','autorouting','smart');
add_line(mdl,'MPC_DUT/4','Logger/1','autorouting','smart');
add_line(mdl,'MPC_DUT/1','Logger/2','autorouting','smart');
add_line(mdl,'Plant_HIL/1','Logger/3','autorouting','smart');
add_line(mdl,'Step_r/1','Logger/4','autorouting','smart');
add_block('simulink/Sinks/Terminator',[mdl '/Term_region'],'Position',[700 330 720 350]);
add_line(mdl,'MPC_DUT/2','Term_region/1','autorouting','smart');  % region_idx non loggato

% Signal logging per Monitor & Tune (External mode): i segnali vanno in SDI, letti da get_hw_results.m
hw_logs = {[mdl '/MPC_DUT'],4,'exec_cycles_hw'; [mdl '/MPC_DUT'],1,'u_hw'; ...
           [mdl '/Step_r'],1,'r_hw'; [mdl '/Plant_HIL'],1,'y_hw'};
for i = 1:size(hw_logs,1)
    ph = get_param(hw_logs{i,1},'PortHandles');
    set_param(ph.Outport(hw_logs{i,2}),'Name',hw_logs{i,3},'DataLogging','on','TestPoint','on');
end
% Logging dello Scope in formato compatibile con External mode (Dataset non supportato)
set_param([mdl '/Scope_ClosedLoop'],'DataLogging','on', ...
    'DataLoggingSaveFormat','Structure With Time','DataLoggingLimitDataPoints','off');

save_system(mdl);

%% 4. Verifica HDL
chk  = checkhdl(dut);
lvl  = {chk.level};
nErr = sum(strcmpi(lvl,'Error'));
fprintf('[%s] checkhdl: %d errori, %d warning, %d messaggi\n', mdl, nErr, ...
    sum(strcmpi(lvl,'Warning')), sum(strcmpi(lvl,'Message')));
for i = 1:numel(chk), fprintf('  %s: %s\n', chk(i).level, chk(i).message); end
assert(nErr == 0, 'checkhdl ha riportato errori');

%% 4b. Generazione HDL (verifica delay balancing NFP + latenza del pipeline)
hdl_log = evalc('makehdl(dut,''TargetDirectory'',''hdlsrc'')');
tok = regexp(hdl_log,'Output port \d+: (\d+) cycles','tokens');
hdl_latency_cycles = 0;
if ~isempty(tok), hdl_latency_cycles = max(cellfun(@(c) str2double(c{1}), tok)); end
assert(contains(hdl_log,'HDL code generation complete'), 'makehdl fallito:\n%s', hdl_log);
fprintf('[%s] makehdl OK, latenza pipeline DUT = %d cicli (job su FPGA = exec_cycles + latenza)\n', ...
    mdl, hdl_latency_cycles);

%% 5. Simulazione e salvataggio array (riallineati: indice k = job k)
so = sim(mdl,'ReturnWorkspaceOutputs','on');
nj = numel(so.y_array);
assert(nj > N_JOBS, 'simulati solo %d job (attesi > %d)', nj, N_JOBS);
exec_cycles_array = so.exec_cycles_array(2:N_JOBS+1);   % risultati del job k
u_array           = so.u_array(2:N_JOBS+1);
y_array           = so.y_array(1:N_JOBS);               % ingressi del job k
r_array           = so.r_array(1:N_JOBS);
exec_cycles_array = exec_cycles_array(:); u_array = u_array(:);
y_array = y_array(:); r_array = r_array(:);
save([mdl '_results.mat'],'exec_cycles_array','u_array','y_array','r_array', ...
    'Fs','Ts','N_NOM','hdl_latency_cycles');
fprintf('[%s] job=%d  cicli max=%d (+%d pipeline = %d su FPGA, budget %d)  y_end=%.5f  u_end=%.2f\n', ...
    mdl, numel(exec_cycles_array), max(exec_cycles_array), hdl_latency_cycles, ...
    max(exec_cycles_array)+hdl_latency_cycles, N_NOM, y_array(end), u_array(end));

%% ------------------------------------------------------------------------
function D = get_embedded_data_10k()
% Dati numerici incorporati (generati offline, MPC Toolbox R2025b).
% Plant: d2c del modello @ 1 kHz -> c2d (zoh) @ 10000 Hz, y = x1.
% Explicit MPC: p = 200 (20 ms), blocchi controllo [20 30 150] (3 mosse libere),
%   Weights.OV = 10.5409, Weights.MVRate = 0.000166667, Weights.MV = 0, u in [-150, 150].
% theta = [x1; x2; r; u_prev].  Regione i: H(:,:,i)*theta <= K(:,i)  (righe normalizzate,
%   tolleranza 1e-6, righe di padding H = 0, K = 1).  u = F(:,i)'*theta + G(i).
D.A = [0.99995009983629146 9.9698940137258129e-05;-0.99698943223994307 0.99396816056768045];
D.B = [4.9899697604295057e-09;9.9698939926397355e-05];
D.H = zeros(10,4,27);
D.H(:,:,1) = [
        -0.675628899  -0.00274124133     0.737236784  9.67859827e-07
          0.91706381  -0.00670652722    -0.398684075 -5.22233592e-06
         0.971416761   0.00223426424    -0.237369931  6.60824895e-07
         0.675628899   0.00274124133    -0.737236784 -9.67859827e-07
         -0.91706381   0.00670652722     0.398684075  5.22233592e-06
        -0.971416761  -0.00223426424     0.237369931 -6.60824895e-07
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,2) = [
         0.675628899   0.00274124133    -0.737236784 -9.67859827e-07
        -0.606233846  -0.00477652105     0.795272098  1.65040723e-18
         0.888297525   0.00254569775    -0.459261392  5.42123743e-18
         0.606233846   0.00477652105    -0.795272098 -1.65040723e-18
        -0.888297525  -0.00254569775     0.459261392 -5.42123743e-18
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,3) = [
         -0.91706381   0.00670652722     0.398684075  5.22233592e-06
        -0.624631107  -0.00425465131     0.780908368  2.49953197e-07
         0.962885274  0.000466317099      -0.2699106 -5.04380736e-07
         0.624631107   0.00425465131    -0.780908368 -2.49953197e-07
        -0.962885274 -0.000466317099       0.2699106  5.04380736e-07
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,4) = [
        -0.971416761  -0.00223426424     0.237369931 -6.60824895e-07
        -0.722525129  -0.00273007829     0.691339268  7.92855491e-07
         0.955063899 -0.000985607565    -0.296398344 -1.46061602e-06
         0.722525129   0.00273007829    -0.691339268 -7.92855491e-07
        -0.955063899  0.000985607565     0.296398344  1.46061602e-06
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,5) = [
        -0.675628899  -0.00274124133     0.737236784  9.67859827e-07
        -0.606233846  -0.00477652105     0.795272098  1.65040723e-18
         0.888297525   0.00254569775    -0.459261392  5.42123743e-18
         0.606233846   0.00477652105    -0.795272098 -1.65040723e-18
        -0.888297525  -0.00254569775     0.459261392 -5.42123743e-18
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,6) = [
          0.91706381  -0.00670652722    -0.398684075 -5.22233592e-06
        -0.624631107  -0.00425465131     0.780908368  2.49953197e-07
         0.962885274  0.000466317099      -0.2699106 -5.04380736e-07
         0.624631107   0.00425465131    -0.780908368 -2.49953197e-07
        -0.962885274 -0.000466317099       0.2699106  5.04380736e-07
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,7) = [
         0.971416761   0.00223426424    -0.237369931  6.60824895e-07
        -0.722525129  -0.00273007829     0.691339268  7.92855491e-07
         0.955063899 -0.000985607565    -0.296398344 -1.46061602e-06
         0.722525129   0.00273007829    -0.691339268 -7.92855491e-07
        -0.955063899  0.000985607565     0.296398344  1.46061602e-06
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,8) = [
         0.624631107   0.00425465131    -0.780908368 -2.49953197e-07
         0.606233846   0.00477652105    -0.795272098 -1.65055097e-18
         -0.22216099  -0.00606186349     0.974991153  8.19508597e-18
          0.22216099   0.00606186349    -0.974991153 -8.19508597e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,9) = [
         0.722525129   0.00273007829    -0.691339268 -7.92855491e-07
        -0.888297525  -0.00254569775     0.459261392 -5.42123743e-18
        -0.359090421  -0.00574469331     0.933285095  6.10981364e-18
         0.359090421   0.00574469331    -0.933285095 -6.10981364e-18
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,10) = [
         0.624631107   0.00425465131    -0.780908368 -2.49953197e-07
        -0.606233846  -0.00477652105     0.795272098  1.65055097e-18
         -0.22216099  -0.00606186349     0.974991153  8.19508597e-18
          0.22216099   0.00606186349    -0.974991153 -8.19508597e-18
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,11) = [
         0.722525129   0.00273007829    -0.691339268 -7.92855491e-07
         0.888297525   0.00254569775    -0.459261392  5.42123743e-18
        -0.359090421  -0.00574469331     0.933285095  6.10981364e-18
         0.359090421   0.00574469331    -0.933285095 -6.10981364e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,12) = [
        -0.955063899  0.000985607565     0.296398344  1.46061602e-06
        -0.962885274 -0.000466317099       0.2699106  5.04380736e-07
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -1              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.H(:,:,13) = [
         0.606233846   0.00477652105    -0.795272098 -1.65035635e-18
        -0.624631107  -0.00425465131     0.780908368  2.49953197e-07
         -0.22216099  -0.00606186349     0.974991153  8.19477747e-18
          0.22216099   0.00606186349    -0.974991153 -8.19477747e-18
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,14) = [
        -0.955063899  0.000985607565     0.296398344  1.46061602e-06
         0.962885274  0.000466317099      -0.2699106 -5.04380736e-07
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,15) = [
        -0.888297525  -0.00254569775     0.459261392 -5.42067483e-18
        -0.722525129  -0.00273007829     0.691339268  7.92855491e-07
        -0.359090421  -0.00574469331     0.933285095  6.10959062e-18
         0.359090421   0.00574469331    -0.933285095 -6.10959062e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,16) = [
        -0.962885274 -0.000466317099       0.2699106  5.04380736e-07
         0.955063899 -0.000985607565    -0.296398344 -1.46061602e-06
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,17) = [
        -0.624631107  -0.00425465131     0.780908368  2.49953197e-07
        -0.606233846  -0.00477652105     0.795272098  1.65055097e-18
         -0.22216099  -0.00606186349     0.974991153  8.19508597e-18
          0.22216099   0.00606186349    -0.974991153 -8.19508597e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,18) = [
        -0.722525129  -0.00273007829     0.691339268  7.92855491e-07
         0.888297525   0.00254569775    -0.459261392  5.42123743e-18
        -0.359090421  -0.00574469331     0.933285095  6.10981364e-18
         0.359090421   0.00574469331    -0.933285095 -6.10981364e-18
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,19) = [
         0.955063899 -0.000985607565    -0.296398344 -1.46061602e-06
         0.962885274  0.000466317099      -0.2699106 -5.04380736e-07
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
                   0               1               0               0
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.H(:,:,20) = [
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
         0.359090421   0.00574469331    -0.933285095  -6.1101814e-18
          0.22216099   0.00606186349    -0.974991153 -8.19505949e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -1              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.H(:,:,21) = [
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
         0.359090421   0.00574469331    -0.933285095  -6.1101814e-18
         -0.22216099  -0.00606186349     0.974991153  8.19505949e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,22) = [
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
          0.22216099   0.00606186349    -0.974991153 -8.19505949e-18
        -0.359090421  -0.00574469331     0.933285095   6.1101814e-18
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,23) = [
         0.417406404   0.00536694126    -0.908704072 -1.17703789e-07
        -0.359090421  -0.00574469331     0.933285095   6.1101814e-18
         -0.22216099  -0.00606186349     0.974991153  8.19505949e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,24) = [
         0.359090421   0.00574469331    -0.933285095 -6.10990123e-18
          0.22216099   0.00606186349    -0.974991153  -8.1947453e-18
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,25) = [
         0.359090421   0.00574469331    -0.933285095 -6.10992297e-18
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
         -0.22216099  -0.00606186349     0.974991153  8.19477747e-18
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,26) = [
          0.22216099   0.00606186349    -0.974991153 -8.19487553e-18
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
        -0.359090421  -0.00574469331     0.933285095  6.11004945e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,27) = [
        -0.417406404  -0.00536694126     0.908704072  1.17703789e-07
        -0.359090421  -0.00574469331     0.933285095   6.1101814e-18
         -0.22216099  -0.00606186349     0.974991153  8.19505949e-18
                   1               0               0               0
                   0               1               0               0
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.K = [   % 10x27
       0.00107029701  -0.00106829701  -0.00699134469   -0.0111088257  -0.00106829701  -0.00699134469   -0.0111088257  -0.00238065146  0.000349859753  -7.3429802e-05  -0.00227206201  -0.00965989025 -0.000270665205    0.0046137921  -0.00733985906  -0.00754455162  -0.00238065146  0.000349859753  -0.00965989025  -0.00738611977  1.43767788e-05   -0.0032220634   0.00417843314  -0.00522642072   0.00379269117  -0.00204443348  -0.00738611977
       0.00699334469   0.00283657327   0.00238265146 -0.000347859753  0.000272665205   7.5429802e-05   0.00227406201  -0.00283457327  -0.00643454178 -0.000270665205  -0.00733985906   -0.0103179624  -7.3429802e-05  -0.00754455162  -0.00227206201    0.0046137921  -0.00283457327  -0.00643454178   -0.0103179624  -0.00861191918  0.000407192715  -0.00574474495  -0.00522642072  -0.00759113986   -0.0032220634  1.43767788e-05  -0.00861191918
        0.0111108257   0.00643654178    0.0103199624   0.00966189025   0.00734185906   0.00754655162   -0.0046117921    0.0112934513   0.00861391918   0.00574674495 -0.000405192715   0.00738811977   0.00759313986 -1.23767788e-05   0.00522842072    0.0032240634   0.00204643348  -0.00379069117  -0.00417643314   -0.0112914513  -0.00204443348   0.00379269117  -0.00759113986   0.00417843314  -0.00574474495  0.000407192715   -0.0112914513
       0.00107029701  0.000272665205   7.5429802e-05   0.00227406201   0.00283657327   0.00238265146 -0.000347859753   0.00204643348  -0.00379069117   0.00759313986   0.00522842072  -0.00417643314   0.00574674495    0.0032240634 -0.000405192715 -1.23767788e-05    0.0112934513   0.00861391918   0.00738811977        0.050001        0.030001        0.030001        0.030001        0.050001      150.001001        0.050001        0.050001
       0.00699334469   0.00734185906   0.00754655162   -0.0046117921   0.00643654178    0.0103199624   0.00966189025        0.030001        0.030001        0.030001        0.030001        0.050001      150.001001      150.001001        0.050001        0.030001        0.050001      150.001001       10.000001        0.030001      150.001001      150.001001      150.001001        0.030001        0.030001        0.030001       10.000001
        0.0111108257        0.030001      150.001001        0.030001      150.001001        0.030001      150.001001      150.001001      150.001001      150.001001      150.001001        0.030001        0.030001        0.030001        0.030001      150.001001        0.030001        0.030001        0.030001      150.001001        0.050001      150.001001        0.050001      150.001001      150.001001      150.001001        0.030001
          150.001001      150.001001        0.030001      150.001001        0.030001      150.001001        0.030001        0.050001      150.001001      150.001001        0.050001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001        0.050001        0.030001               1        0.030001        0.030001               1        0.030001      150.001001
          150.001001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001        0.030001               1               1        0.030001       10.000001               1               1        0.030001               1        0.030001               1        0.050001       10.000001      150.001001               1      150.001001      150.001001               1      150.001001        0.050001
                   1               1               1               1               1               1               1      150.001001               1               1      150.001001        0.030001               1               1      150.001001               1      150.001001               1        0.030001        0.030001               1               1               1               1               1               1        0.030001
                   1               1               1               1               1               1               1               1               1               1               1      150.001001               1               1               1               1               1               1      150.001001      150.001001               1               1               1               1               1               1      150.001001
    ];
D.F = [   % 4x27
         -94776.6001 -1.16415322e-10     -76296.0636     -112648.002 -1.16415322e-10     -76296.0636     -112648.002  1.16415322e-10               0  1.16415322e-10               0      -39013.753 -1.16415322e-10      -39013.753               0      -39013.753  1.16415322e-10               0      -39013.753 -3.99438994e-11 -3.99438994e-11  1.64015047e-10 -3.99438994e-11  8.09113105e-11  8.09113105e-11  5.82351786e-11 -3.99438994e-11
          -384.53881               0     -519.687771     -425.643139               0     -519.687771     -425.643139 -7.27595761e-12               0 -7.27595761e-12               0     -501.632267 -7.27595761e-12     -501.632267               0     -501.632267 -7.27595761e-12               0     -501.632267  1.52368234e-12  1.52368234e-12 -3.02702599e-12  1.52368234e-12 -1.69585315e-12 -1.69585315e-12  4.46462293e-12  1.52368234e-12
          103418.898 -4.65661287e-10      95384.6741      107785.853 -4.65661287e-10      95384.6741      107785.853 -4.65661287e-10               0 -4.65661287e-10               0      84933.9058               0      84933.9058 -9.31322575e-10      84933.9058 -4.65661287e-10               0      84933.9058 -1.24835657e-10 -1.24835657e-10 -2.91043131e-10 -1.24835657e-10 -4.61433255e-10 -2.91043131e-10 -7.42986472e-10 -1.24835657e-10
         0.135770486 -2.84217094e-14    0.0305307322     0.123613122 -2.84217094e-14    0.0305307322     0.123613122  2.84217094e-14 -2.84217094e-14  2.84217094e-14 -2.84217094e-14    0.0110014281  2.84217094e-14    0.0110014281 -2.84217094e-14    0.0110014281  2.84217094e-14 -2.84217094e-14    0.0110014281               0               0               0               0               0               0               0               0
    ];
D.G = [   % 1x27
                   0             150     -140.908713      204.390294            -150      140.908713     -204.390294             150             150             150             150      -540.45243            -150      151.250288            -150     -151.250288            -150            -150       540.45243             150             150             150             150            -150            -150            -150            -150
    ];
end
