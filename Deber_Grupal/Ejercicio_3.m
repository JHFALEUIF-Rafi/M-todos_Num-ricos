function Ejercicio_3(P1, P2)
%EJERCICIO_3 Grafica la recta que pasa por dos puntos y analiza sus intersecciones.
%   Ejercicio_3(P1, P2) grafica la recta que pasa por P1 y P2, marca
%   sus intersecciones con los ejes, calcula la pendiente y muestra la
%   ecuación de la recta en pantalla y como etiqueta del eje y.
%
%   Ejercicio_3 sin parámetros (o con el botón Run) pide los dos puntos
%   por teclado.
%
%   Parámetros de entrada:
%     P1 - primer punto, vector [x1 y1]
%     P2 - segundo punto, vector [x2 y2]. Debe cumplirse x1 ~= x2
%
%   Resultados en pantalla:
%     - Pendiente m = (y2 - y1) / (x2 - x1)
%     - Ecuación de la recta y = m*x + b
%     - Intersección con el eje y: siempre existe y es única, (0, b)
%     - Intersección con el eje x: (-b/m, 0) si m ~= 0; si m = 0 no existe
%       (recta paralela al eje x) o no es única (la recta es el eje x)
%
%   Ejemplos:
%     Ejercicio_3([1 3], [4 9])     %pendiente 2, corta los ejes en (0, 1) y (-0.5, 0)
%     Ejercicio_3([-2 3], [5 3])    %recta horizontal: no corta al eje x
%     Ejercicio_3([-1 0], [3 0])    %la recta es el eje x

if nargin < 2
    P1 = input("Ingrese el primer punto [x1 y1]: ");
    P2 = input("Ingrese el segundo punto [x2 y2]: ");
end

if length(P1) ~= 2 || length(P2) ~= 2
    fprintf("Error: cada punto debe ser un vector de la forma [x y]\n");
    return
end

x1 = P1(1);
y1 = P1(2);
x2 = P2(1);
y2 = P2(2);

if x1 == x2
    fprintf("Error: las abscisas deben ser distintas, x1 = x2 = %g da una recta vertical\n", x1);
    return
end

%c) Pendiente y ordenada en el origen
m = (y2 - y1) / (x2 - x1);
b = y1 - m*x1;

%d) Ecuación de la recta como texto
if m == 0
    ecuacion = sprintf("y = %.4g", b);
elseif b > 0
    ecuacion = sprintf("y = %.4gx + %.4g", m, b);
elseif b < 0
    ecuacion = sprintf("y = %.4gx - %.4g", m, abs(b));
else
    ecuacion = sprintf("y = %.4gx", m);
end

fprintf("Puntos: P1 = (%g, %g) y P2 = (%g, %g)\n", x1, y1, x2, y2);
fprintf("Pendiente: m = %.4g\n", m);
fprintf("Ecuación de la recta: %s\n", ecuacion);

%b) Intersección con el eje y (x = 0): siempre existe y es única
fprintf("Intersección con el eje y: (0, %.4g)\n", b);

%b) Intersección con el eje x (y = 0)
if m ~= 0
    xi = -b/m;
    if b == 0
        xi = 0;     %evita mostrar -0 cuando la recta pasa por el origen
    end
    hayCorteX = true;
    fprintf("Intersección con el eje x: (%.4g, 0)\n", xi);
elseif b == 0
    hayCorteX = false;
    fprintf("Intersección con el eje x: no es única, la recta coincide con el eje x\n");
else
    hayCorteX = false;
    fprintf("Intersección con el eje x: no existe, la recta es paralela al eje x\n");
end

%a) Dominio que incluya los dos puntos y las intersecciones
xs = [x1 x2 0];
if hayCorteX
    xs = [xs xi];
end
margen = 0.2*(max(xs) - min(xs)) + 1;
x = linspace(min(xs) - margen, max(xs) + margen, 200);
y = m*x + b;

figure
h1 = plot(x, y, "b-", "LineWidth", 1.5);
hold on
h2 = plot([x1 x2], [y1 y2], "ko", "MarkerFaceColor", "k");
h3 = plot(0, b, "rs", "MarkerSize", 9, "MarkerFaceColor", "r");
text(0, b, sprintf("  (0, %.4g)", b), "Color", "r", "VerticalAlignment", "top")
handles = [h1 h2 h3];
nombres = ["Recta", "Puntos dados", "Corte con el eje y"];
if hayCorteX
    h4 = plot(xi, 0, "g^", "MarkerSize", 9, "MarkerFaceColor", "g");
    text(xi, 0, sprintf("  (%.4g, 0)", xi), "Color", [0 0.5 0], "VerticalAlignment", "bottom")
    handles = [handles h4];
    nombres = [nombres, "Corte con el eje x"];
end

%c) Pendiente en la gráfica, junto al punto medio entre P1 y P2
text((x1 + x2)/2, (y1 + y2)/2, sprintf("  m = %.4g", m), "FontWeight", "bold")

%Ejes x e y
xline(0, "k:");
yline(0, "k:");
hold off

title("Recta que pasa por dos puntos")
xlabel("x")
ylabel(ecuacion)     %d) la ecuación como etiqueta del eje y
legend(handles, nombres, "Location", "best")
grid on
end
