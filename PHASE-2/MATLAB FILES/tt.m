clc;
close all;
clear all;

f=75;fs=8000;
b=10000;a=[1 -0.28];
t=0:1/fs:1;
x=sin(2*pi*f*t);
lx=length(x);

figure(1);
subplot(2,1,1);
plot(t,x);
subplot(2,1,2);
plot(abs(fft(x)));

figure(2);
noise=randn(1,lx);
y=x+noise;
subplot(2,1,1);
plot(y);
subplot(2,1,2);
plot(abs(fft(noise)));
fc=input('enter the cutoff frequency');% cutoff frequency
n=input('order of the filter'); % filter order
fn=fs/2; % to satisfy Nyquist condition
[b,a]=butter(n,fc/fn,'low');
figure(4);
p=filter(b,a,y);
plot(t,p);