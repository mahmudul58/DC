frequency = 1;       % Hz
amplitude = 2;
duration = 10;        % seconds
samplingRate = 100; % Samples/second

t = 0:1/samplingRate:duration;

% Triangle wave from absolute value of a sawtooth-like function
x = 4* amplitude * abs(t * frequency - floor(t * frequency + 0.5)) - amplitude;


% Plot
plot(t, x, 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Manual Triangular Wave');

