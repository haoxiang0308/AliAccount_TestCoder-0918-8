"""
solve_quadratic(a, b, c)

Solves the quadratic equation ax² + bx + c = 0
Returns a tuple of the two solutions (x₁, x₂)
"""
function solve_quadratic(a, b, c)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        sqrt_discriminant = sqrt(Complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Example usage:
# a, b, c = 1, -5, 6  # x² - 5x + 6 = 0
# solutions = solve_quadratic(a, b, c)
# println("Solutions: ", solutions)