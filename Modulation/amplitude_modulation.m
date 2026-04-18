% Parameters
Fs = 10000;            % Sampling frequency (Hz)
t = 0:1/Fs:0.01;       % Time vector (10 ms)
fc = 1000;             % Carrier frequency (Hz)
fm = 100;              % Message frequency (Hz)
Am = 1;                % Message amplitude
Ac = 1;                % Carrier amplitude
mu = 0.5;              % Modulation index (0 < mu < 1 for under modulation)

% Message signal
m = Am * cos(2 * pi * fm * t);

% Carrier signal
c = Ac * cos(2 * pi * fc * t);

% AM signal
s = (1 + mu * cos(2 * pi * fm * t)) .* c;

% Plotting
figure;

subplot(3,1,1);
plot(t, m);
title('Message Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,2);
plot(t, c);
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,3);
plot(t, s);
title('AM Modulated Signal');
xlabel('Time (s)');
ylabel('Amplitude');
