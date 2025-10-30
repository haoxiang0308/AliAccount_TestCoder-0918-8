% MATLAB script to plot a graph with multiple lines and save to a file with a random name

% Generate some sample data for multiple lines
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x).*exp(-x/5);

% Create the plot with multiple lines
figure;
plot(x, y1, 'r-', 'LineWidth', 2);  % Red line for sin(x)
hold on;
plot(x, y2, 'b--', 'LineWidth', 2); % Blue dashed line for cos(x)
plot(x, y3, 'g:', 'LineWidth', 2);  % Green dotted line for damped sin wave
hold off;

% Add labels and title
xlabel('X values');
ylabel('Y values');
title('Multiple Lines Plot: sin(x), cos(x), and damped sin wave');
legend('sin(x)', 'cos(x)', 'sin(x)*exp(-x/5)', 'Location', 'best');
grid on;

% Generate a random filename
random_name = ['plot_' num2str(randi(999999)) '.png'];

% Save the plot to the random filename
saveas(gcf, random_name);

fprintf('Plot saved as %s\n', random_name);