% prueba_matlab.m
% Script sencillo para comprobar que MATLAB funciona en VS Code.

clc; clear; close all;

disp('=== Prueba de MATLAB en VS Code ===');
fprintf('Versión de MATLAB: %s\n', version);

% Operaciones básicas
a = 5;
b = 3;
fprintf('a + b = %d\n', a + b);
fprintf('a * b = %d\n', a * b);

% Matrices y sistema lineal
A = [4 -1 0; -1 4 -1; 0 -1 4];
y = [2; 4; 10];
x = A \ y;
disp('Solución de A*x = y:');
disp(x);
fprintf('Residuo ||A*x - y|| = %.2e\n', norm(A*x - y));

% Método numérico: bisección para f(x) = x^2 - 2 (raíz = sqrt(2))
f = @(x) x.^2 - 2;
lo = 0; hi = 2; tol = 1e-10;
while (hi - lo) / 2 > tol
    m = (lo + hi) / 2;
    if f(lo) * f(m) <= 0
        hi = m;
    else
        lo = m;
    end
end
raiz = (lo + hi) / 2;
fprintf('Bisección: raíz ≈ %.10f (sqrt(2) = %.10f)\n', raiz, sqrt(2));

% Gráfica
t = linspace(0, 2*pi, 200);
figure;
plot(t, sin(t), 'b-', t, cos(t), 'r--', 'LineWidth', 1.5);
grid on;
legend('sin(t)', 'cos(t)');
title('Prueba de gráfica en MATLAB');
xlabel('t'); ylabel('valor');

disp('=== Todo funciona correctamente ===');
