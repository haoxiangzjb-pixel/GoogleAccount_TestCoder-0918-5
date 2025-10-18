% MATLAB script to plot a sine wave
% Generate x values from 0 to 2*pi
x = linspace(0, 2*pi, 1000);

% Calculate y values as sine of x
y = sin(x);

% Create the plot
figure;
plot(x, y);

% Add labels and title
xlabel('x');
ylabel('sin(x)');
title('Sine Wave');

% Add grid for better visualization
grid on;

% Set axis limits
xlim([0, 2*pi]);