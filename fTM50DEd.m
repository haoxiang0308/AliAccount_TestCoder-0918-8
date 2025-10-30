% Bucle en MATLAB que calcula la suma de una serie
n = input('Introduzca el numero de terminos de la serie: ');
suma = 0;

for i = 1:n
    suma = suma + 1/i;  % Ejemplo: serie harmonica
end

fprintf('La suma de la serie es: %.4f\n', suma);