% this program generate a square wav based on sine signals and sign()
% function returns: +1 if the input > 0, 0 if the input = 0, and -1 if the input < 0 
frequency = 1; % Hz
amplitude = 2;
duration = 10; % seconds
samplingRate = 100; % Samples per second

% Create the time vector
t = 0:1/samplingRate:duration-1/samplingRate;


% Create the signal
x = amplitude * sign(sin(2 * pi * frequency * t));
% Plot the signal
plot(t, x,'LineWidth', 1.5);

xlabel('Time (s)');
ylabel('Amplitude');
title(' Sine square Signal');







