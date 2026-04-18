clc;
clear;

% Input binary data (length must be even for 2-bit grouping)
data = [1 0 0 0 1 1 0 1];  % 8 bits = 4 symbols

% Check length
if mod(length(data), 2) ~= 0
    error('Input data length must be even for 2B1Q.');
end

% Bit and symbol specs
fs = 100;               % samples per second
symbol_duration = 1;    % seconds per symbol (2 bits per symbol)
samples_per_symbol = fs * symbol_duration;

% Time vector for full signal
num_symbols = length(data) / 2;
time = 0:1/fs:(num_symbols * symbol_duration) - 1/fs;

% 2B1Q Mapping Table
map = containers.Map({'00', '01', '10', '11'}, [-3, -1, 3, 1]);

% Generate 2B1Q waveform
twoB1Q = [];
for i = 1:2:length(data)
    pair = sprintf('%d%d', data(i), data(i+1));
    level = map(pair);
    twoB1Q = [twoB1Q level * ones(1, samples_per_symbol)];
end

% Plotting
figure;
plot(time, twoB1Q, 'LineWidth', 2);
axis([0 num_symbols * symbol_duration -3.5 3.5]);
grid on;
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('2B1Q (2 Binary 1 Quaternary) Line Coding');
xticks(0:symbol_duration:num_symbols);
yticks([-3 -1 0 1 3]);
