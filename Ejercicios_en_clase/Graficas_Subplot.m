x = -100:0.5:100;
y = 3*x-2;
y1 = x.^2 + 2*x-3;
y2 = 2.71.^x;
y3 = sin(x);

subplot(2,2,1)
plot(x,y, "ro") 
title("Función Lineal")

subplot(2,2,2)
plot(x,y1,"g*")
title("Función Cuadrática")

subplot(2,2,3)
plot(x,y2,"b-")
title("Función Exponencial")

subplot(2,2,4)
plot(x,y3,"r+")
title("Función Seno")