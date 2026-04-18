clc;
clear;
close all;
% ==============================
% COMMON PARAMETERS
% ==============================
fs = 100;
bit_duration = 1;
data = [ 0 1 0 0 1 1 1 0];
% ==============================

t = 0:1/fs:bit_duration - 1/fs;
        signal = [];

        for i = 1:length(data)
            if data(i) == 0
                val = 1;
            else
                val = -1;
            end
            signal = [signal val * ones(1, length(t))];
        end

        time = 0:1/fs:(length(data)*bit_duration) - 1/fs;

     

% ==============================
% PLOTTING (COMMON)
% ==============================
figure;
plot(time, signal, 'LineWidth', 2);
axis([0 length(data) * bit_duration -1.5 1.5]);
grid on;

xlabel('Time (s)');
ylabel('Amplitude (V)');
title('Polar NRZ short Line Coding');

xticks(0:bit_duration:length(data)+1);
yticks([-1 0 1]);