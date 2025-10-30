% MATLAB script to plot a graph with multiple lines and save it with a random filename

% Generate sample data for multiple lines
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x) .* cos(x);
y4 = sin(x) + cos(x);

% Create the plot with multiple lines
figure;
plot(x, y1, 'r-', 'LineWidth', 2); hold on;
plot(x, y2, 'b--', 'LineWidth', 2);
plot(x, y3, 'g:', 'LineWidth', 2);
plot(x, y4, 'm-.', 'LineWidth', 2);

% Add labels and title
xlabel('X-axis');
ylabel('Y-axis');
title('Multiple Lines Plot');
legend('sin(x)', 'cos(x)', 'sin(x)*cos(x)', 'sin(x)+cos(x)');
grid on;

% Generate a random filename
random_name = ['plot_' num2str(randi(9999)) '.png'];

% Save the plot to the file with the random name
saveas(gcf, random_name);

fprintf('Plot saved as %s\n', random_name);