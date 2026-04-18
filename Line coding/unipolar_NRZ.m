clc;
clear;

% Input binary data
data = [1 0 1 1 0 0 1 0];

% Bit specifications
bit_duration = 1;  % duration of one bit (in seconds)
fs = 30;          % sampling frequency in Hz
t = 0:1/fs:bit_duration - 1/fs;  % time vector for 1 bit
N = length(data);  % number of bits

% Time vector for entire signal
time = 0:1/fs:bit_duration*N - 1/fs;

% Signal generation
unipolar_nrz = [];

for i = 1:N
    if data(i) == 1
        unipolar_nrz = [unipolar_nrz ones(1, length(t))];  % High for '1'
    else
        unipolar_nrz = [unipolar_nrz zeros(1, length(t))]; % Low for '0'
    end
end

% Plotting
figure;
plot(time, unipolar_nrz, 'LineWidth', 2);
axis([0 bit_duration*N 0 1]);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Unipolar NRZ Line Coding');
xticks(0:bit_duration:N);
yticks([0 1]);