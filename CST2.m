clear; clc; close all;

% Parameters
Q = 1e-9;             
d = 5e-3;             
eps0 = 8.854187e-12;  
k = 1 / (4 * pi * eps0); 

% 2D Grid generation (XZ plane at y=0)
[X, Z] = meshgrid(linspace(-50e-3, 50e-3, 300), linspace(0, 20e-3, 300));
Y = 0; 

% Method of Images calculation
R1 = sqrt(X.^2 + Y.^2 + (Z - d).^2); 
R2 = sqrt(X.^2 + Y.^2 + (Z + d).^2); 
V = k * Q * (1./R1 - 1./R2);

% Verification points in meters: (0,0,3), (0,0,0), (2,0,4)
x_test = [0, 0, 2e-3];           
y_test = [0, 0, 0];           
z_test = [3e-3, 7e-3, 4e-3];        

R1_test = sqrt(x_test.^2 + y_test.^2 + (z_test - d).^2);
R2_test = sqrt(x_test.^2 + y_test.^2 + (z_test + d).^2);
V_test = k * Q * (1./R1_test - 1./R2_test);

% Print verification results
fprintf('\n--- VERIFICATION RESULTS ---\n');
for i = 1:length(x_test)
    fprintf('V at (%.0f, %.0f, %.0f) mm = %.2f V\n', ...
        x_test(i)*1000, y_test(i)*1000, z_test(i)*1000, V_test(i));
end

% Plotting
figure('Name', 'Electric Potential');
contourf(X*1000, Z*1000, V, 60, 'LineStyle', 'none');
colormap('jet'); 
colorbar;
title('Potential V(x, 0, z)');
xlabel('x (mm)');
ylabel('z (mm)');

hold on; 
for i = 1:length(x_test)
    % Plot marker
    plot(x_test(i)*1000, z_test(i)*1000, 'ko', 'MarkerFaceColor', 'w', ...
        'MarkerSize', 6, 'LineWidth', 1.5);
    
    % Add text label
    text(x_test(i)*1000, z_test(i)*1000, sprintf('  %.1f V', V_test(i)), ...
        'Color', 'k', 'BackgroundColor', 'w', 'FontSize', 9, ...
        'FontWeight', 'bold', 'Margin', 2);
end
hold off;