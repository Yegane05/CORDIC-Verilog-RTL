 clear all; close all; clc;

try
    data = readmatrix('implemented_values.txt');
catch
    data = csvread('implemented_values.txt'); 
end


angle_in = data(:, 1); 
cos_circuit = data(:, 2);
sin_circuit = data(:, 3);


cos_ideal = cos(angle_in);
sin_ideal = sin(angle_in);


error_cos = abs(cos_ideal - cos_circuit);
error_sin = abs(sin_ideal - sin_circuit);


figure;

subplot(2,1,1);
plot(angle_in, error_cos, 'r', 'LineWidth', 1.5);
title('Cos Error (Absolute)');
xlabel('Angle (Rad)'); ylabel('Error');
grid on;

subplot(2,1,2);
plot(angle_in, error_sin, 'b', 'LineWidth', 1.5);
title('Sin Error (Absolute)');
xlabel('Angle (Rad)'); ylabel('Error');
grid on;


fprintf('Maximum Cos Error: %f\n', max(error_cos));
fprintf('Maximum Sin Error: %f\n', max(error_sin));


if max(error_cos) < 1e-3 && max(error_sin) < 1e-3
    disp('TEST PASSED: Accuracy is acceptable.');
else
    disp('TEST FAILED: Error is too high.');
end