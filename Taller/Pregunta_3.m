hex = input("Ingrese dos dígitos hexadecimales: ", "s");
hex = upper(hex);     

if length(hex) ~= 2
    fprintf("Error: debe ingresar 2 dígitos hexadecimales y tiene %d\n", length(hex));
    return
end

bin = hexABin(hex);

if bin(1) == "1"
    sig = "-";
else
    sig = "+";
end

dec = 0;
for i = 2:length(bin)
    dec = dec + (str2double(bin(i)) * 2^(length(bin)-i));
end

fprintf("Hexadecimal: %s\n", hex);
fprintf("Binario (8 bits): %s\n", bin);
fprintf("Signo: %s\n", sig);
fprintf("Magnitud: %s = %d\n", bin(2:8), dec);
fprintf("El número decimal con signo y magnitud es: %s%d\n", sig, dec);

function bin = hexABin(hex)
    digitos = '0123456789ABCDEF';
    bin = '';
    for i = 1:length(hex)
        val = find(digitos == hex(i)) - 1;    %valor del dígito: 0 a 15
        if isempty(val)
            error("El carácter %s no es un dígito hexadecimal", hex(i));
        end
        bits = '';
        for j = 1:4
            bits = [num2str(mod(val, 2)) bits];
            val = floor(val / 2);
        end
        bin = [bin bits];
    end
end
