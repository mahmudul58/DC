clc;
clear;

% Input binary data
data = [1 1 0 1 0 1 0 0];

% Bit and sampling specs
bit_duration = 1;     % duration of one bit in seconds
fs = 1000;             % samples per second
N = length(data);
samples_per_bit = fs * bit_duration;
half_samples = samples_per_bit / 2;

% Time vector for full signal
time = 0:1/fs:(N*bit_duration) - 1/fs;

% Generate the Polar RZ waveform
polar_rz = [];

for i = 1:length(data)
    if data(i) == 1
        % +1 V for first half, 0 V for second half
        bit_wave = [ones(1, half_samples), zeros(1, half_samples)];
    else
        % -1 V for first half, 0 V for second half
        bit_wave = [-ones(1, half_samples), zeros(1, half_samples)];
    end
    polar_rz = [polar_rz bit_wave];  % append the waveform for this bit
end

% Plot the Polar RZ signal
figure;
plot(time, polar_rz, 'LineWidth', 2);
axis([0 N*bit_duration -1.5 1.5]);
grid on;
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('Polar RZ Line Coding');
xticks(0:bit_duration:N);
yticks([-1 0 1]);
