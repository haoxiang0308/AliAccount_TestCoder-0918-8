% MATLAB script to plot a sine wave
% This script generates and plots a sine wave

% Define the x-axis values
x = linspace(0, 4*pi, 1000);  % 1000 points from 0 to 4*pi

% Calculate the sine wave values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add labels and title
xlabel('x');
ylabel('sin(x)');
title('Sine Wave Plot');

% Add grid for better visualization
grid on;

% Set axis limits for better view
xlim([0, 4*pi]);

% Display the plot
disp('Sine wave plot created and displayed.');