frequency = 2; % Hz
amplitude = 3;
duration = 4; % seconds
samplingRate = 100; % Samples per second

% Create the time vector
t = 0:1/samplingRate:duration;

% Create the signal
y1 = amplitude * sin(2 * pi * frequency * t);
y2 = amplitude * cos(2 * pi * frequency * t);
% Plot the signal
plot(t, y1);
hold on;
plot(t,y2);
xlabel('Time (s)');
ylabel('Amplitude');
title(' Sine cosine combined Signal');
legend('Sine Wave', 'Cosine Wave');