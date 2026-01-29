"""
Resuelve una ecuación lineal de la forma ax + b = 0.

Parámetros:
    a (Number): coeficiente de x
    b (Number): término constante

Retorna:
    x (Number): solución de la ecuación

Lanza:
    ArgumentError: si a = 0 (ecuación no lineal o sin solución única)
"""
function solve_linear_equation(a::Number, b::Number)
    if a == 0
        throw(ArgumentError("El coeficiente 'a' no puede ser cero para una ecuación lineal"))
    end
    return -b / a
end

# Ejemplos de uso
if abspath(PROGRAM_FILE) == @__FILE__
    # Ejemplo 1: 2x + 4 = 0 → x = -2
    println("Ejemplo 1: 2x + 4 = 0")
    println("Solución: x = $(solve_linear_equation(2, 4))")
    
    # Ejemplo 2: 3x - 6 = 0 → x = 2
    println("\nEjemplo 2: 3x - 6 = 0")
    println("Solución: x = $(solve_linear_equation(3, -6))")
    
    # Ejemplo 3: -5x + 10 = 0 → x = 2
    println("\nEjemplo 3: -5x + 10 = 0")
    println("Solución: x = $(solve_linear_equation(-5, 10))")
end
