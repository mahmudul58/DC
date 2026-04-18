% Simple Frequency vs Amplitude plot
Fs = 50;                    % Sampling frequency (Hz)
t = 0:1/Fs:1-1/Fs;          % Time vector: 1 second
x = sin(2*pi*50*t);           % A 50 Hz sine wave
N = length(x);                % Signal length
X = fft(x);                   % Compute FFT
f = (0:N-1)*(Fs/N);           % Frequency axis

amplitude = abs(X)/N;         % Amplitude spectrum (normalized)
disp(amplitude);
% Plot frequency vs amplitude
figure;
plot(f, amplitude);
xlabel('Frequency (Hz)');
ylabel('Amplitude');
title('Frequency vs Amplitude');
%xlim([0 Fs/2]);               % Only show positive frequencies
%grid on;
