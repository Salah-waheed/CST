% --- Verification for Part (a): Surface Charge Density ---
clear; clc; close all;

% 1. Define Parameters (using standard SI units for calculation)
Q = 1e-9;             % Charge magnitude = 1 nC
d = 5e-3;            % Distance to charge = 10 mm
x_mm = linspace(-50, 50, 500); % X-axis points in mm
x = x_mm * 1e-3;      % Convert x points to meters

% 2. Analytical Formula (Method of Images)
% sigma = -Q*d / (2*pi * (x^2 + d^2)^(3/2))
sigma = -(Q * d) ./ (2 * pi * (x.^2 + d^2).^(3/2));

% 3. Plotting
figure('Name', 'Surface Charge Density Verification');
plot(x_mm, sigma, 'b-', 'LineWidth', 2);
grid on;
title('Analytical Surface Charge Density \sigma(x) at z = 0');
xlabel('Distance along x-axis (mm)');
ylabel('Surface Charge Density (C/m^2)');

% This command reads the two-column text file
cst_results = readmatrix('cst_data.txt'); 

% This splits the data into X and Y variables
CST_x_data = cst_results(:, 1) - 20;
CST_sigma_data = cst_results(:, 2); 

% This plots the red dashed line on top of your analytical blue line
hold on;
plot(CST_x_data, CST_sigma_data, 'r--', 'LineWidth', 2);
legend('Analytical (Images)', 'CST Simulation');