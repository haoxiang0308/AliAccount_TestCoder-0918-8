function avg = calculate_mean(numbers)
% CALCULATE_MEAN Вычисляет среднее значение массива чисел
%   AVG = CALCULATE_MEAN(NUMBERS) принимает вектор чисел NUMBERS и 
%   возвращает их среднее значение как AVG.

    if isempty(numbers)
        avg = NaN; % Возвращаем NaN, если массив пуст
    else
        avg = sum(numbers) / length(numbers);
    end
end