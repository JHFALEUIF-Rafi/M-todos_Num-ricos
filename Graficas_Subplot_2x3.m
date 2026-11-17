%Seis pares de funciones en una matriz de subplots de 2 x 3
%Cada grupo usa un dominio distinto, según dónde están definidas sus funciones
xt = -2*pi:0.05:2*pi;   %trigonométricas
xe = -3:0.05:3;         %exponenciales
xl = 0.05:0.05:10;      %logaritmos: solo existen para x > 0
xr = -100:0.5:100;      %rectas

%1. Seno y coseno
y1 = sin(xt);
y2 = cos(xt);

%2. Cosecante y secante
y3 = csc(xt);
y4 = sec(xt);

%3. Tangente y cotangente
y5 = tan(xt);
y6 = cot(xt);

%4. Exponenciales
y7 = exp(xe);
y8 = exp(-xe);

%5. Logaritmo natural y su cuadrado
y9 = log(xl);
y10 = log(xl).^2;

%6. Rectas
y11 = 3*xr-2;
y12 = -3*xr+2;

subplot(2,3,1)
plot(xt,y1,"r-",xt,y2,"b--")
title("Seno y Coseno")
legend("sen x", "cos x")

%Puntos en vez de líneas para no unir las ramas en las asíntotas
subplot(2,3,2)
plot(xt,y3,"r.",xt,y4,"b.")
ylim([-10 10])
title("Cosecante y Secante")
legend("csc x", "sec x")

subplot(2,3,3)
plot(xt,y5,"r.",xt,y6,"b.")
ylim([-10 10])
title("Tangente y Cotangente")
legend("tan x", "ctg x")

subplot(2,3,4)
plot(xe,y7,"r-",xe,y8,"b--")
title("Exponenciales")
legend("e^x", "e^{-x}")

subplot(2,3,5)
plot(xl,y9,"r-",xl,y10,"b--")
title("Logaritmos")
legend("log x", "(log x)^2")

subplot(2,3,6)
plot(xr,y11,"r-",xr,y12,"b--")
title("Rectas")
legend("3x-2", "-3x+2")
