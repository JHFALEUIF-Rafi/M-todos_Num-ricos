%Transformar de Binario a Decimal
bin = input("Ingrese un número binario: ", "s"); 
dec = 0;

if bin(1) == "1"
    sig = "-";
else
    sig = "+";
end

for i = 2:length(bin)
    dec = dec + (str2double(bin(i)) * 2^(length(bin)-i));
end
fprintf("El número decimal es: %s%d\n", sig, dec);