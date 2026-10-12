%% 
% Modificare con il proprio path di installazione di Vivado
hdlsetuptoolpath("ToolName", "Xilinx Vivado", "ToolPath", "C:\Xilinx\Vivado\2024.1\bin\vivado.bat"); 

%% Inizializzazione parametri
Kp = 0.25;
Ki = 0.001;
Kd = 0;
Kn = 100;
Ts = 1/10000;