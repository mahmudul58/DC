frequency = 5; % Hz
amplitude = 3;
duration = 4; % seconds
samplingRate = 100; % Samples per second

% Create the time vector
t = 0:1/samplingRate:duration;

% Create the signal
y = amplitude * sin(2 * pi * frequency * t);

% Plot the signal
plot(t, y);
xlabel('Time (s)');
ylabel('Amplitude');
title('Simple Sinusoidal Signal');