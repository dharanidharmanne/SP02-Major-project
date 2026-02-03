clc
clear all;

f=75;fs=8000;
b=10000;a=[1, -0.28];
t=0:1/fs:1;
x=sin(2*pi*f*t);

figure(1)
subplot(2,1,1)
plot(t,x);
subplot(2,1,2)
plot(abs(fft(x)))

figure(2)
noise=randn(1,length(t));
y=x+noise;
plot(noise)

figure(3)
plot(abs(fft(y)))

figure(4)
filt=filter(b,a,y);
plot(filt)

figure(5)
[h,w]=freqz(b,a);
subplot(2,1,1);
plot(w/pi,abs(h))
subplot(2,1,2);
plot(w/pi,angle(h))

figure(6)
zplane(b,a)