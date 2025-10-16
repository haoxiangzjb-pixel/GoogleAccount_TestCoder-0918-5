% MATLAB script to plot a sine wave
% Generate x values from 0 to 4π with small increments
x = linspace(0, 4*pi, 1000);

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Optional: Add labels and formatting
xlim([0, 4*pi]);