%Ejercicio 2: una ventana dividida en tres paneles
x = -2*pi:0.05:2*pi;

y1 = x.^2 - 4;      %f(x) = x^2 - 4
y2 = 4*sin(x);      %g(x) = 4 sen(x)

%Panel 1: las dos funciones
subplot(3,1,1)
plot(x,y1,"r-",x,y2,"b--","LineWidth",1.5)
title("f(x) y g(x)")
xlabel("x")
ylabel("y")
legend("f(x) = x^2 - 4", "g(x) = 4 sen(x)")
grid on

%Panel 2: solo f(x)
subplot(3,1,2)
plot(x,y1,"r-","LineWidth",1.5)
title("Función cuadrática f(x) = x^2 - 4")
xlabel("x")
ylabel("f(x)")
grid on

%Panel 3: solo g(x)
subplot(3,1,3)
plot(x,y2,"b--","LineWidth",1.5)
title("Función seno g(x) = 4 sen(x)")
xlabel("x")
ylabel("g(x)")
grid on
