%% build_cl_5k.m
% Anello chiuso  set-point -> MPC_DUT -> plant  @ 5000 Hz (script standalone).
% Modello a rate singola Ts = 1/Fs (FixedStepDiscrete): e' la rate a cui gira l'ARM nel
% software interface model (Monitor & Tune). In HW un passo del DUT = 1 ciclo del clock
% dell'IP core (100 MHz, impostato nel Workflow Advisor): il job di controllo dura pochi
% cicli di clock dentro un singolo periodo Ts dell'ARM.
% Scheduling auto-temporizzato: un nuovo job parte quando busy = 0 (in HW: ogni passo
% ARM; in simulazione: appena il DUT ha finito). Plant, riferimento e logger avanzano una
% volta per job, quindi la sequenza dell'anello chiuso e' identica in simulazione e su FPGA.
% Uscita: modello mpc_cl_5k.slx + mpc_cl_5k_results.mat
clear; clc;

%% Parametri
Fs     = 5000;         % frequenza di controllo [Hz]
Ts     = 2e-4;         % periodo di controllo [s] = rate del modello / dell'ARM
T_clk  = 1e-8;         % clock IP core 100 MHz (solo HW)
N_NOM  = 20000;       % budget di cicli di clock per periodo (Ts / T_clk)
N_JOBS = 150;      % job simulati (0.03 s di anello chiuso)
K_STEP = 25;      % job del gradino di riferimento (t = 0.005 s)
mdl    = 'mpc_cl_5k';
dut    = [mdl '/MPC_DUT'];
D      = get_embedded_data_5k();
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
function D = get_embedded_data_5k()
% Dati numerici incorporati (generati offline, MPC Toolbox R2025b).
% Plant: d2c del modello @ 1 kHz -> c2d (zoh) @ 5000 Hz, y = x1.
% Explicit MPC: p = 100 (20 ms), blocchi controllo [10 15 75] (3 mosse libere),
%   Weights.OV = 14.9071, Weights.MVRate = 0.000166667, Weights.MV = 0, u in [-150, 150].
% theta = [x1; x2; r; u_prev].  Regione i: H(:,:,i)*theta <= K(:,i)  (righe normalizzate,
%   tolleranza 1e-6, righe di padding H = 0, K = 1).  u = F(:,i)'*theta + G(i).
D.A = [0.9998008033728869 0.00019879153728260147;-1.9879154343730108 0.9878733054325759];
D.B = [1.9919569164021069e-08;0.00019879153690846783];
D.H = zeros(10,4,27);
D.H(:,:,1) = [
        -0.675636245  -0.00274093123     0.737230054  9.67584785e-07
         0.915762352  -0.00663872952    -0.401665584 -5.17761074e-06
         0.972553763   0.00223871757      -0.2326675  6.64219277e-07
         0.675636245   0.00274093123    -0.737230054 -9.67584785e-07
        -0.915762352   0.00663872952     0.401665584  5.17761074e-06
        -0.972553763  -0.00223871757       0.2326675 -6.64219277e-07
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,2) = [
         0.675636245   0.00274093123    -0.737230054 -9.67584785e-07
        -0.606029735  -0.00478285296     0.795427612 -9.65583934e-19
         0.889270789   0.00255093113    -0.457373979 -8.39128447e-19
         0.606029735   0.00478285296    -0.795427612  9.65583934e-19
        -0.889270789  -0.00255093113     0.457373979  8.39128447e-19
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,3) = [
        -0.915762352   0.00663872952     0.401665584  5.17761074e-06
        -0.624437986  -0.00426062275     0.781062769  2.49250048e-07
         0.963679284  0.000468921697    -0.267061825 -5.02466244e-07
         0.624437986   0.00426062275    -0.781062769 -2.49250048e-07
        -0.963679284 -0.000468921697     0.267061825  5.02466244e-07
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,4) = [
        -0.972553763  -0.00223871757       0.2326675 -6.64219277e-07
        -0.723012147  -0.00273105743     0.690829919  7.91893457e-07
         0.955518908 -0.000978325964    -0.294928228 -1.45575882e-06
         0.723012147   0.00273105743    -0.690829919 -7.91893457e-07
        -0.955518908  0.000978325964     0.294928228  1.45575882e-06
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,5) = [
        -0.675636245  -0.00274093123     0.737230054  9.67584785e-07
        -0.606029735  -0.00478285296     0.795427612 -9.65583934e-19
         0.889270789   0.00255093113    -0.457373979 -8.39128447e-19
         0.606029735   0.00478285296    -0.795427612  9.65583934e-19
        -0.889270789  -0.00255093113     0.457373979  8.39128447e-19
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,6) = [
         0.915762352  -0.00663872952    -0.401665584 -5.17761074e-06
        -0.624437986  -0.00426062275     0.781062769  2.49250048e-07
         0.963679284  0.000468921697    -0.267061825 -5.02466244e-07
         0.624437986   0.00426062275    -0.781062769 -2.49250048e-07
        -0.963679284 -0.000468921697     0.267061825  5.02466244e-07
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,7) = [
         0.972553763   0.00223871757      -0.2326675  6.64219277e-07
        -0.723012147  -0.00273105743     0.690829919  7.91893457e-07
         0.955518908 -0.000978325964    -0.294928228 -1.45575882e-06
         0.723012147   0.00273105743    -0.690829919 -7.91893457e-07
        -0.955518908  0.000978325964     0.294928228  1.45575882e-06
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,8) = [
         0.624437986   0.00426062275    -0.781062769 -2.49250048e-07
         0.606029735   0.00478285296    -0.795427612  9.65439902e-19
        -0.220180709  -0.00605792692     0.975440289 -2.53229252e-18
         0.220180709   0.00605792692    -0.975440289  2.53229252e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,9) = [
         0.723012147   0.00273105743    -0.690829919 -7.91893457e-07
        -0.889270789  -0.00255093113     0.457373979  8.39128447e-19
        -0.357802481  -0.00574503191      0.93377962 -2.04531456e-18
         0.357802481   0.00574503191     -0.93377962  2.04531456e-18
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,10) = [
         0.624437986   0.00426062275    -0.781062769 -2.49250048e-07
        -0.606029735  -0.00478285296     0.795427612 -9.65439902e-19
        -0.220180709  -0.00605792692     0.975440289 -2.53229252e-18
         0.220180709   0.00605792692    -0.975440289  2.53229252e-18
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,11) = [
         0.723012147   0.00273105743    -0.690829919 -7.91893457e-07
         0.889270789   0.00255093113    -0.457373979 -8.39128447e-19
        -0.357802481  -0.00574503191      0.93377962 -2.04531456e-18
         0.357802481   0.00574503191     -0.93377962  2.04531456e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,12) = [
        -0.955518908  0.000978325964     0.294928228  1.45575882e-06
        -0.963679284 -0.000468921697     0.267061825  5.02466244e-07
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -1              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.H(:,:,13) = [
         0.606029735   0.00478285296    -0.795427612  9.65463006e-19
        -0.624437986  -0.00426062275     0.781062769  2.49250048e-07
        -0.220180709  -0.00605792692     0.975440289 -2.53237005e-18
         0.220180709   0.00605792692    -0.975440289  2.53237005e-18
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,14) = [
        -0.955518908  0.000978325964     0.294928228  1.45575882e-06
         0.963679284  0.000468921697    -0.267061825 -5.02466244e-07
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,15) = [
        -0.889270789  -0.00255093113     0.457373979  8.38973354e-19
        -0.723012147  -0.00273105743     0.690829919  7.91893457e-07
        -0.357802481  -0.00574503191      0.93377962 -2.04509132e-18
         0.357802481   0.00574503191     -0.93377962  2.04509132e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,16) = [
        -0.963679284 -0.000468921697     0.267061825  5.02466244e-07
         0.955518908 -0.000978325964    -0.294928228 -1.45575882e-06
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,17) = [
        -0.624437986  -0.00426062275     0.781062769  2.49250048e-07
        -0.606029735  -0.00478285296     0.795427612 -9.65439902e-19
        -0.220180709  -0.00605792692     0.975440289 -2.53229252e-18
         0.220180709   0.00605792692    -0.975440289  2.53229252e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
    ];
D.H(:,:,18) = [
        -0.723012147  -0.00273105743     0.690829919  7.91893457e-07
         0.889270789   0.00255093113    -0.457373979 -8.39128447e-19
        -0.357802481  -0.00574503191      0.93377962 -2.04531456e-18
         0.357802481   0.00574503191     -0.93377962  2.04531456e-18
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,19) = [
         0.955518908 -0.000978325964    -0.294928228 -1.45575882e-06
         0.963679284  0.000468921697    -0.267061825 -5.02466244e-07
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
                   0               1               0               0
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.H(:,:,20) = [
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
         0.357802481   0.00574503191     -0.93377962  2.04508638e-18
         0.220180709   0.00605792692    -0.975440289  2.53229177e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -1              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.H(:,:,21) = [
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
         0.357802481   0.00574503191     -0.93377962  2.04508638e-18
        -0.220180709  -0.00605792692     0.975440289 -2.53229177e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,22) = [
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
         0.220180709   0.00605792692    -0.975440289  2.53229177e-18
        -0.357802481  -0.00574503191      0.93377962 -2.04508638e-18
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,23) = [
         0.416337077   0.00536850711    -0.909194488 -1.17418467e-07
        -0.357802481  -0.00574503191      0.93377962 -2.04508638e-18
        -0.220180709  -0.00605792692     0.975440289 -2.53229177e-18
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,24) = [
         0.357802481   0.00574503191     -0.93377962  2.04511818e-18
         0.220180709   0.00605792692    -0.975440289  2.53233707e-18
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,25) = [
         0.357802481   0.00574503191     -0.93377962  2.04513748e-18
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
        -0.220180709  -0.00605792692     0.975440289 -2.53237005e-18
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,26) = [
         0.220180709   0.00605792692    -0.975440289  2.53232544e-18
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
        -0.357802481  -0.00574503191      0.93377962 -2.04512916e-18
                   1               0               0               0
                   0               0               1               0
                   0               0               0               1
                  -0              -0              -1              -0
                  -0              -0              -0              -1
                   0               0               0               0
                   0               0               0               0
    ];
D.H(:,:,27) = [
        -0.416337077  -0.00536850711     0.909194488  1.17418467e-07
        -0.357802481  -0.00574503191      0.93377962 -2.04508638e-18
        -0.220180709  -0.00605792692     0.975440289 -2.53229177e-18
                   1               0               0               0
                   0               1               0               0
                   0               0               1               0
                   0               0               0               1
                  -1              -0              -0              -0
                  -0              -0              -1              -0
                  -0              -0              -0              -1
    ];
D.K = [   % 10x27
       0.00107004461  -0.00106804461  -0.00693380897   -0.0111969263  -0.00106804461  -0.00693380897   -0.0111969263   -0.0023857588  0.000364949556   -7.179987e-05  -0.00228658158   -0.0096894957 -0.000271590903   0.00465242883  -0.00738614952  -0.00759892983   -0.0023857588  0.000364949556   -0.0096894957  -0.00740947312   3.0921177e-05  -0.00324009304   0.00420030126  -0.00525204462   0.00381483933  -0.00207928022  -0.00740947312
       0.00693580897   0.00284196765    0.0023877588 -0.000362949556  0.000273590903    7.379987e-05   0.00228858158  -0.00283996765  -0.00647745192 -0.000271590903  -0.00738614952   -0.0103728913   -7.179987e-05  -0.00759892983  -0.00228658158   0.00465242883  -0.00283996765  -0.00647745192   -0.0103728913  -0.00863865617  0.000428227782  -0.00577833189  -0.00525204462  -0.00762884091  -0.00324009304   3.0921177e-05  -0.00863865617
        0.0111989263   0.00647945192    0.0103748913    0.0096914957   0.00738814952   0.00760092983  -0.00465042883    0.0113298926   0.00864065617   0.00578033189 -0.000426227782   0.00741147312   0.00763084091  -2.8921177e-05   0.00525404462   0.00324209304   0.00208128022  -0.00381283933  -0.00419830126   -0.0113278926  -0.00207928022   0.00381483933  -0.00762884091   0.00420030126  -0.00577833189  0.000428227782   -0.0113278926
       0.00107004461  0.000273590903    7.379987e-05   0.00228858158   0.00284196765    0.0023877588 -0.000362949556   0.00208128022  -0.00381283933   0.00763084091   0.00525404462  -0.00419830126   0.00578033189   0.00324209304 -0.000426227782  -2.8921177e-05    0.0113298926   0.00864065617   0.00741147312        0.050001        0.030001        0.030001        0.030001        0.050001      150.001001        0.050001        0.050001
       0.00693580897   0.00738814952   0.00760092983  -0.00465042883   0.00647945192    0.0103748913    0.0096914957        0.030001        0.030001        0.030001        0.030001        0.050001      150.001001      150.001001        0.050001        0.030001        0.050001      150.001001       10.000001        0.030001      150.001001      150.001001      150.001001        0.030001        0.030001        0.030001       10.000001
        0.0111989263        0.030001      150.001001        0.030001      150.001001        0.030001      150.001001      150.001001      150.001001      150.001001      150.001001        0.030001        0.030001        0.030001        0.030001      150.001001        0.030001        0.030001        0.030001      150.001001        0.050001      150.001001        0.050001      150.001001      150.001001      150.001001        0.030001
          150.001001      150.001001        0.030001      150.001001        0.030001      150.001001        0.030001        0.050001      150.001001      150.001001        0.050001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001        0.050001        0.030001               1        0.030001        0.030001               1        0.030001      150.001001
          150.001001      150.001001      150.001001      150.001001      150.001001      150.001001      150.001001        0.030001               1               1        0.030001       10.000001               1               1        0.030001               1        0.030001               1        0.050001       10.000001      150.001001               1      150.001001      150.001001               1      150.001001        0.050001
                   1               1               1               1               1               1               1      150.001001               1               1      150.001001        0.030001               1               1      150.001001               1      150.001001               1        0.030001        0.030001               1               1               1               1               1               1        0.030001
                   1               1               1               1               1               1               1               1               1               1               1      150.001001               1               1               1               1               1               1      150.001001      150.001001               1               1               1               1               1               1      150.001001
    ];
D.F = [   % 4x27
         -94800.0072  1.16415322e-10      -76164.638     -112757.347  1.16415322e-10      -76164.638     -112757.347  1.16415322e-10 -4.65661287e-10  1.16415322e-10 -4.65661287e-10     -38895.8076  1.16415322e-10     -38895.8076 -1.16415322e-10     -38895.8076  1.16415322e-10 -4.65661287e-10     -38895.8076 -1.05648878e-10 -1.05648878e-10  3.99787013e-11 -1.05648878e-10   4.1060515e-11   3.3123386e-10 -1.86552903e-10 -1.05648878e-10
         -384.586088               0     -519.681373     -425.922016               0     -519.681373     -425.922016               0  -1.8189894e-12               0  -1.8189894e-12     -501.546539               0     -501.546539               0     -501.546539               0  -1.8189894e-12     -501.546539 -3.25292978e-12 -3.25292978e-12 -4.55086185e-12 -3.25292978e-12 -1.29793207e-12 -4.51705517e-12 -1.02010926e-12 -3.25292978e-12
           103442.37  6.98491931e-10      95268.6485      107738.368  6.98491931e-10      95268.6485      107738.368  6.98491931e-10               0  6.98491931e-10               0      84940.4387  6.98491931e-10      84940.4387               0      84940.4387  6.98491931e-10               0      84940.4387  1.31620195e-11  1.31620195e-11  2.14858643e-10  1.31620195e-11  5.47129253e-10  5.47129253e-10  9.90411074e-10  1.31620195e-11
         0.135763949               0    0.0304018015     0.123499731               0    0.0304018015     0.123499731  5.68434189e-14  5.68434189e-14  5.68434189e-14  5.68434189e-14    0.0109696839  5.68434189e-14    0.0109696839  5.68434189e-14    0.0109696839  5.68434189e-14  5.68434189e-14    0.0109696839  8.52651283e-14  8.52651283e-14  8.52651283e-14  8.52651283e-14  8.52651283e-14  8.52651283e-14  8.52651283e-14  8.52651283e-14
    ];
D.G = [   % 1x27
                   0             150     -141.120374      206.759747            -150      141.120374     -206.759747             150             150             150             150     -542.314841            -150      152.795351            -150     -152.795351            -150            -150      542.314841             150             150             150             150            -150            -150            -150            -150
    ];
end
