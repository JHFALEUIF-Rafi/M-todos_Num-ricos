%Ejercicio 7: binario con coma, normalización para 32 bits (mantisa 1,...)
bin = input("Ingrese un número binario con coma: ", "s");
n = length(bin);

%Validación: solo 0, 1 y como máximo una coma, con al menos un dígito
comas = 0;
nDig = 0;
for i = 1:n
    if bin(i) == ","
        comas = comas + 1;
    elseif bin(i) == "0" || bin(i) == "1"
        nDig = nDig + 1;
    else
        fprintf("Error: el carácter '%s' no es 0, 1 ni coma\n", bin(i));
        return
    end
end
if nDig < 1 || comas > 1
    fprintf("Error: debe ingresar al menos un dígito y como máximo una coma\n");
    return
end

%Buscar coma
i = 1;
while i<=n && bin(i)~=","
    i = i + 1;
end

%Dividir el vector bin
binE = bin(1:i-1);    %parte entera
binD = bin(i+1:n);    %parte decimal
nE = length(binE);

%Todos los dígitos juntos, sin la coma
dig = [binE binD];

%Buscar el primer 1
p = 1;
while p<=length(dig) && dig(p)~="1"
    p = p + 1;
end

if p > length(dig)
    fprintf("El número es cero: no se puede normalizar\n");
    return
end

%Mantisa 1,...: la coma queda justo después del primer 1
mantisa = dig(p+1:end);
if isempty(mantisa)
    mantisa = '0';
end
potencia = nE - p;

if potencia > 0
    fprintf("La coma se desplaza %d posiciones a la izquierda\n", potencia);
elseif potencia < 0
    fprintf("La coma se desplaza %d posiciones a la derecha\n", -potencia);
else
    fprintf("La coma no se desplaza\n");
end
fprintf("Número normalizado: 1,%s x 2^%d\n", mantisa, potencia);
