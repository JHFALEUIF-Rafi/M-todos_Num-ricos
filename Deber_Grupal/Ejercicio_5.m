%Ejercicio 5: binario entero a hexadecimal (grupos de 4 bits)
bin = input("Ingrese un número binario entero: ", "s");

%Validación: al menos un dígito y solo 0 y 1
if length(bin) < 1
    fprintf("Error: debe ingresar al menos un dígito\n");
    return
end
for i = 1:length(bin)
    if bin(i) ~= "0" && bin(i) ~= "1"
        fprintf("Error: el carácter '%s' no es 0 ni 1\n", bin(i));
        return
    end
end

%Completar el primer bloque con ceros a la izquierda (comillas simples: bin sigue siendo texto)
n = length(bin);
faltan = mod(4 - mod(n, 4), 4);
for i = 1:faltan
    bin = ['0' bin];
end

%Agrupar de 4 en 4 y convertir cada grupo con notación posicional
digitos = '0123456789ABCDEF';
nG = length(bin) / 4;
hex = '';
grupos = '';
valores = '';
for g = 1:nG
    grupo = bin(4*g-3 : 4*g);
    val = 0;
    for i = 1:4
        val = val + (str2double(grupo(i)) * 2^(4-i));
    end
    hex = [hex digitos(val+1)];
    if g > 1
        grupos = [grupos ' - '];
        valores = [valores ' - '];
    end
    grupos = [grupos grupo];
    valores = [valores sprintf('%d', val)];
end

fprintf("Grupos binarios: %s\n", grupos);
fprintf("Valores decimales por grupo: %s\n", valores);
fprintf("Resultado hexadecimal: %s\n", hex);
