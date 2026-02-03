clc
clear all
load RahulPPG.mat;
% Signal acquired from MAX30102 module
Ir=Rahul.RawIR;
Fs=100;
Red=Rahul.RawRed;

%plotting Red and IR signals
Ir_dc=mean(Ir);
Ir_ac= Ir-Ir_dc;
Red_dc=mean(Red);
Red_ac= Red-Red_dc;
Red_ac= -Red_ac / max (Red_ac); 
Ir_ac = -Ir_ac / max (Ir_ac);

%normalization
figure
plot(Red_ac(2:length(Red_ac)),'r')
title("Normalized RED PPG signal");

figure
plot(Ir_ac(5:length(Ir_ac)),'b')
title("Normalized IR PPG signal");

%EMD application

[a,b]=emd(Red_ac(2:length(Red_ac)));
%emd(Red_ac(2:length(Red_ac)));
%title("EMD on Normalized RED PPG signal")
[c,d]=emd(Ir_ac(4:length(Ir_ac)));
%emd(Ir_ac(4:length(Ir_ac)));
%title("EMD on Normalized IR PPG signal")

%PHASE-1 ENDS

%FFT calculation of IMFs

% for indc = 1:8
%     t=(0:length(a(:,indc))-1)/Fs;
%     Spe=fft(a(:,indc));
%     plot(f,abs(Spe))
% end

%RED IMF DATA
a1=fft(a(:,1));
a2=fft(a(:,2));
a3=fft(a(:,3));
a4=fft(a(:,4));
a5=fft(a(:,5));
a6=fft(a(:,6));
a7=fft(a(:,7));
a8=fft(a(:,8));

%IR IMF DATA
c1=fft(c(:,1));
c2=fft(c(:,2));
c3=fft(c(:,3));
c4=fft(c(:,4));
c5=fft(c(:,5));
c6=fft(c(:,6));
c7=fft(c(:,7));

%plotting of Spectrum RED and IR
n = length((c(:,1)));          
f = (0:n-1)*(Fs/n);


plot(f,abs(c1))
xlabel('Sample')
ylabel('Amplitude')
title("Spectrum IMF7")

RedFFT=[a1,a2,a3,a4,a5,a6,a7,a8]
IrFFT=[c1,c2,c3,c4,c5,c6,c7]