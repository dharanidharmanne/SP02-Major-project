clc
clear all

% MAJOR PROJECT PHASE -1 
% BATCH - 8 7ECE1 (2021-22) under Dr K ASHOKA REDDY sir guidance
% Department of ECE
% Matlab Code for performing the decimation on the signal.

load RahulPPG.mat;
% Signal acquired from MAX30102 module
Ir=Rahul.RawIR;
Ir=Ir(3:length(Ir));
Ir_dc=mean(Ir);
Ir_ac= Ir-Ir_dc;

Fs=100;
Red=Rahul.RawRed;
Red=Red(3:length(Red));
Red_dc=mean(Red);
Red_ac= Red-Red_dc;

tiledlayout(4,1)
nexttile
Ir=decimate(Ir,10);
plot(Ir);
title("IR plot (Decimated)");
xlabel("Time(s)");

nexttile
Red=decimate(Red,10);
plot(Red,"-r");
title("Red plot (Decimated)");
xlabel("Time(s)");

r=fft(Red_ac);
i=fft(Ir_ac);

nexttile
i=decimate(i,2);
plot (abs(i));
title("IR spectrum");
xlabel("Frequency(Hz)");

nexttile
plot(abs(r),"-r");
title("Red spectrum");
xlabel("Frequency(Hz)");
