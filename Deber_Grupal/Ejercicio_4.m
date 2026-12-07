%Ejercicio 4: binario entero a octal (grupos de 3 bits)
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
faltan = mod(3 - mod(n, 3), 3);
for i = 1:faltan
    bin = ['0' bin];
end

%Agrupar de 3 en 3 y convertir cada grupo con notación posicional
digitos = '01234567';
nG = length(bin) / 3;
oct = '';
grupos = '';
valores = '';
for g = 1:nG
    grupo = bin(3*g-2 : 3*g);
    val = 0;
    for i = 1:3
        val = val + (str2double(grupo(i)) * 2^(3-i));
    end
    oct = [oct digitos(val+1)];
    if g > 1
        grupos = [grupos ' - '];
        valores = [valores ' - '];
    end
    grupos = [grupos grupo];
    valores = [valores sprintf('%d', val)];
end

fprintf("Grupos binarios: %s\n", grupos);
fprintf("Valores decimales por grupo: %s\n", valores);
fprintf("Resultado octal: %s\n", oct);
