% x(t)=A*e-alpha*t signal
A = 5;             % Initial amplitude
alpha = 2;             % Decay rate
duration = 2;      % seconds
samplingRate = 20;
t = 0:1/samplingRate:duration;

x = A * exp(-alpha * t);

plot(t, x);
xlabel('Time (s)');
ylabel('Amplitude');
title('Exponential Decay: x(t) = A · exp(-a·t)');