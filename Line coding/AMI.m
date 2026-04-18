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
samples_per_bit = fs * bit_duration;
        signal = [];
        last = -1;

        for i = 1:length(data)
            if data(i) == 1
                last = -last;
                val = last;
            else
                val = 0;
            end
            signal = [signal val * ones(1, samples_per_bit)];
        end

        time = 0:1/fs:(length(data)*bit_duration) - 1/fs;

        title_text = 'Bipolar AMI Line Coding';
        y_limits = [-1.5 1.5];
        y_ticks = [-1 0 1];


% ==============================
% PLOTTING (COMMON)
% ==============================
figure;
plot(time, signal, 'LineWidth', 2);
axis([0 length(data) * bit_duration -1.5 1.5]);
grid on;

xlabel('Time (s)');
ylabel('Amplitude (V)');
title(title_text);

xticks(0:bit_duration:length(data)+1);
yticks(y_ticks);