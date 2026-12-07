%Gráficas
x = -100:0.5:100;
y = 5*x-3;
y1 = 3*x+2;
plot(x,y, "ro",x,y1,"g--") %"Color(ingles) forma"

title("Función Lineal")
xlabel("Tiempo")
ylabel("y = mx + b")
legend("5x-3", "3x+2")