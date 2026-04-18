frequency = 1;       % Hz
amplitude = 2;
duration = 4;        % seconds
samplingRate = 100; % Samples per second

% Time vector
t = 0:1/samplingRate:duration-1/samplingRate;

% Generate sawtooth manually (range: -A to +A)
x = 2 * amplitude * (t * frequency - floor(t * frequency + 0.5));

% Plot
plot(t, x, 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Manually Generated Sawtooth Signal');

