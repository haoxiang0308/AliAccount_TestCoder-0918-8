# Function to solve quadratic equation ax^2 + bx + c = 0
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One real root
        root = -b / (2*a)
        return (root,)
    else
        # Complex roots
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imag_part)
        root2 = complex(real_part, -imag_part)
        return (root1, root2)
    end
end

# Example usage:
# println(solve_quadratic(1.0, -5.0, 6.0))  # Should give (3.0, 2.0)
# println(solve_quadratic(1.0, -2.0, 1.0))  # Should give (1.0,)
# println(solve_quadratic(1.0, 0.0, 1.0))   # Should give (0.0 + 1.0im, 0.0 - 1.0im)