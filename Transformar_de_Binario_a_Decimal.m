%Transformar de Binario a Decimal
bin = input("Ingrese un número binario: ", "s");
n = length(bin);

%Buscar coma
i=1;
while i<=n && bin(i)~=","
    i=i+1;
end

%Dividir el vector bin
binE=bin(1:i-1); %parte entera
binD=bin(i+1:n); %parte decimal

%Parte entera (binE)
nE = length(binE);
decE = 0;
for i=1: nE 
    decE = decE + (str2double(binE(i)) * 2^(length(binE)-i));
end

%Parte decimal (binD)
nD = length(binD);
decD = 0;
for i=1:nD
    decD = decD + (str2double(binD(i)) * 2^(-i));
end

dec = decE + decD;
fprintf("El número decimal es: %f\n", dec);



