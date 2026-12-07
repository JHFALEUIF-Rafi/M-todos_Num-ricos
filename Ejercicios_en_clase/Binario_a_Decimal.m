%Transformar de Binario a Decimal
bin = input("Ingrese un número binario: ", "s"); 
dec = 0;
for i = 1:length(bin)
    dec = dec + (str2double(bin(i)) * 2^(length(bin)-i));
end
fprintf("El número decimal es: %d\n", dec);
