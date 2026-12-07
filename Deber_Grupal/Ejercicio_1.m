%Ejercicio 1: dos funciones en la misma ventana y sobre los mismos ejes
x = -2*pi:0.05:2*pi;

y1 = x.^2 - 4;      %f(x) = x^2 - 4
y2 = 4*sin(x);      %g(x) = 4 sen(x)

plot(x,y1,"r-",x,y2,"b--","LineWidth",1.5)
title("Función cuadrática y función seno")
xlabel("x")
ylabel("y")
legend("f(x) = x^2 - 4", "g(x) = 4 sen(x)")
grid on
