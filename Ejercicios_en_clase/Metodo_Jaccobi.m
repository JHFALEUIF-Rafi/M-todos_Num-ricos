%Metodo Jaccobi
A = [10 -1 2 0; -1 11 -1 3; 2 -1 10 -1; 0 3 -1 8];
B = [6; 25; 11; 15];

x = [0; 0; 0; 0]; %k = 1
k=2;
e=0.01;%Error deseado
E=100; %Error Calculado
while  e<E
    for i=1:4
        cal=0;
        for j=1:4
            if i ~= j
            cal = cal + (-A(i,j)*x(j,k-1));
            end
        end
        x(k,i) = (cal + B(i)) / A(i,i);
    end
Num =max((x(k)-x(k-1)));
Den = max(x(k));
E = Num/Den;
k=k+1;
end
x
k
E