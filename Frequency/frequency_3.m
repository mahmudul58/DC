Fs = 800;                          % Sampling frequency (Hz. IT must be greater of equal to the operating frequency as 50 and 150 Hz
t = 0:1/Fs:1-1/Fs;                  % 1 second time vector

% Signal: two sine waves at 50 Hz and 150 Hz
x = sin(2*pi*50*t) + 0.5*sin(2*pi*150*t)+ 0.25*sin(2*pi*300*t);

N = length(x);                     % Number of samples
X = fft(x);                        % Compute FFT
f = (0:N-1)*(Fs/N);                % Frequency vector (Hz)

amplitude = abs(X)/N;              % Normalize amplitude

% Plot frequency domain
figure;
plot(f, amplitude);
xlabel('Frequency (Hz)');
ylabel('Amplitude');
title('Frequency Domain Representation');
xlim([0 Fs/2]);                    % Show only positive frequencies
grid on;
