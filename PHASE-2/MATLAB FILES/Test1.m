clc
clear all
t=0:0.0001:1-0.0001; 
s=sin(2*pi*10*t)+sin(2*pi*20*t)+sin(2*pi*30*t)

figure
plot(s)
hold on
findpeaks(s)


