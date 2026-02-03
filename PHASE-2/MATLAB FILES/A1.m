clc
clear all;

%let transfunc be 1s+1/2s2+2s+2
% n=[1,1];
% d=[2,2,2];
% zplane(n,d)

rp=1;
rs=40;
wp=0.2;
ws=0.5;
[N,wn]=buttord(wp,ws,rp,rs);
[b,a]=butter(N,wn);
[h,w]=freqz(b,a);
figure(1)
subplot(2,1,1);
plot(w/pi,abs(h))
subplot(2,1,2);
plot(w/pi,angle(h))
figure(2)
zplane(b,a)

