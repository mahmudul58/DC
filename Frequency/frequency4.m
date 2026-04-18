clc;
clear;
close all;

% Parameters
A = 1;          % Amplitude
f = 5;          % Signal frequency (Hz)
Fs = 100;       % Sampling frequency (must be > 2*f)
t = 0:1/Fs:1-1/Fs;

% Time domain signal
x = A * sin(2*pi*f*t);

% FFT
N = length(x);
X = fft(x);

% Frequency axis
freq = (0:N-1)*(Fs/N);

% Amplitude spectrum
amplitude = abs(X)/N;

% Only positive frequencies
freq = freq(1:N/2);
amplitude = amplitude(1:N/2);

% Plot
figure;
plot(freq, amplitude, 'LineWidth', 2);
xlabel('Frequency (Hz)');
ylabel('Amplitude');
title('Frequency Domain Representation of S(t) = A sin(2\pi f t)');
grid on;