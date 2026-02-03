clc
clear all

% MAJOR PROJECT PHASE -1 
% BATCH - 8 7ECE1 (2021-22) under Dr K ASHOKA REDDY sir guidance
% Department of ECE
% Matlab Code for performing plotting the signal acquired through BIOPAC MP150.

load VP.mat;
% Signal acquired from BIOPAC MP150 SYSTEM
fs=1000;
pp=ppgdata{:,1};
t = (0:size(pp)-1)/fs;
plot(t,pp)
title("PPG plot using BIOPAC MP 150");
