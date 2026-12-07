%Parte decimal (binD). Fragmento: requiere binD, decE y sig definidos antes
nD=length(binD);
decD=0;
for i=1:nD
    decD=decD+(str2double(binD(i))*2^(-i));
end
dec = decE + decD;
fprintf("El número decimal es: %s%f\n", sig, dec);
