function solve_quadratic(a, b, c)
    """
    Решает квадратное уравнение ax² + bx + c = 0
    Возвращает кортеж из двух корней или (NaN, NaN) если a = 0
    """
    if a == 0
        # Если a = 0, это не квадратное уравнение
        if b == 0
            # Если b и a равны 0, то уравнение не имеет смысла или c = 0
            return (NaN, NaN)
        else
            # Линейное уравнение bx + c = 0, x = -c/b
            x = -c / b
            return (x, x)
        end
    end
    
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(Complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования
println("Примеры решения квадратных уравнений:")
println("x² - 5x + 6 = 0: ", solve_quadratic(1, -5, 6))
println("x² - 2x + 1 = 0: ", solve_quadratic(1, -2, 1))
println("x² + 1 = 0: ", solve_quadratic(1, 0, 1))
println("2x + 4 = 0: ", solve_quadratic(0, 2, 4))