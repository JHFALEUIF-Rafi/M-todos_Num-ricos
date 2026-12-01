x = -4500:1:2700;       
xr = deg2rad(x);        

y1 = tand(x+2);
y2 = tand(x);

y3 = exp(2*xr);
y4 = exp(xr);

f = y1 + y3;

subplot(3,1,1)
plot(x,f,"k.")
ylim([-10 10])
title("f(x) = tan(x+2) + e^{2x}")
xlabel("x (grados)")
ylabel("f(x)")
legend("tan(x+2) + e^{2x}")

subplot(3,1,2)
plot(x,y1,"r.",x,y2,"b+")
ylim([-10 10])
title("Funciones Tangente")
xlabel("x (grados)")
ylabel("y")
legend("tan(x+2)", "tan(x)")

subplot(3,1,3)
plot(x,y3,"m-",x,y4,"g--")
title("Funciones Exponenciales")
xlabel("x (grados)")
ylabel("y")
legend("e^{2x}", "e^{x}")
