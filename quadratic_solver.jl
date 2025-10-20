# Function to solve quadratic equations of the form ax^2 + bx + c = 0
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        return (complex(real_part, imaginary_part), complex(real_part, -imaginary_part))
    end
end

# Example usage:
# println(solve_quadratic(1.0, -5.0, 6.0))  # Should give (3.0, 2.0)
# println(solve_quadratic(1.0, 0.0, 1.0))   # Should give complex solutions
# println(solve_quadratic(1.0, -2.0, 1.0))  # Should give (1.0, 1.0)