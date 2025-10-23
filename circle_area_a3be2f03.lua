-- Функция для вычисления площади круга
function circle_area(radius)
    local pi = 3.141592653589793
    return pi * radius * radius
end

-- Пример использования
print("Площадь круга с радиусом 10:", circle_area(10))