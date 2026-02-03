%ANNEXURE 
clc
clear all

% MAJOR PROJECT PHASE -1 
% BATCH - 8 7ECE1 (2021-22) under Dr K ASHOKA REDDY sir guidance
% Department of ECE
% Matlab Code after receiving the signal. Performed plotting and FFT on it.

load RahulPPG.mat;
% Signal acquired from MAX 30100 module

Ir=Rahul.RawIR;
Ir=Ir(3:length(Ir));
Ir_dc=mean(Ir);
Ir_ac= Ir-Ir_dc;

Fs=100;
Red=Rahul.RawRed;
Red=Red(3:length(Red));
Red_dc=mean(Red);
Red_ac= Red-Red_dc;
t = (0:length(Ir)-1)/Fs;
t1 = (0:length(Red)-1)/Fs;

tiledlayout(4,1)
nexttile
plot (t,Ir)
title("IR plot");
xlabel("Time(s)");

nexttile
plot(t1,Red,"-r");
title("Red plot");
xlabel("Time(s)");

r=fft(Red_ac);
i=fft(Ir_ac);
f=linspace(-Fs,Fs,length(r));

nexttile
plot (f,abs(i));
title("IR spectrum");
xlabel("Frequency(Hz)");

nexttile
plot(f,abs(r),"-r");
title("Red spectrum");
xlabel("Frequency(Hz)");

