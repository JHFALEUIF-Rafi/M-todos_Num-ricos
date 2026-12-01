bin = input("Ingrese una palabra de 32 bits: ", "s");

bin = strrep(bin, ' ', '');

if length(bin) ~= 32
    fprintf("Error: la palabra debe tener 32 bits y tiene %d\n", length(bin));
    return
end

binExp = bin(2:9);    
mant = bin(10:32);    

%Signo
if bin(1) == "1"
    sig = "-";
else
    sig = "+";
end

nExp = length(binExp);
expExceso = 0;
for i = 1:nExp
    expExceso = expExceso + (str2double(binExp(i)) * 2^(nExp-i));
end

expSin = expExceso - 127;

fprintf("La palabra de 32 bits tiene una estructura de:\n");
fprintf("signo=%s\n", sig);
fprintf("exp en exceso=%d\n", expExceso);
fprintf("exp= %d\n", expSin);
fprintf("mantisa= %s\n", mant);
fprintf("Número: %s1,%sx2e%d\n", sig, mant, expSin);
