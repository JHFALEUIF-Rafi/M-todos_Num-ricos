% Ejercicio1.m
% Cuatro rectas con distinta pendiente en el primer cuadrante.

clc; clear; close all;

x = linspace(0, 10, 100);   % solo x >= 0
m = [0.5 1 2 3];            % pendientes
colores = {'r', 'g', 'b', 'm'};

figure; hold on;
for i = 1:length(m)
    y = m(i) * x;           % y = m*x, pasa por el origen
    plot(x, y, colores{i}, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('m = %.1f', m(i)));
end
hold off;

xlim([0 10]);   % limitar al primer cuadrante
grid on;
xlabel('x'); ylabel('y');
title('Rectas con diferentes pendientes');
legend('Location', 'northwest');
