"""
Function to solve quadratic equations of the form ax^2 + bx + c = 0
Returns a tuple of the two solutions (x1, x2) or appropriate values for edge cases.
"""
function solve_quadratic(a, b, c)
    # Check if it's actually a quadratic equation
    if a == 0
        if b == 0
            # No variable terms, either no solution (if c ≠ 0) or infinite solutions (if c = 0)
            if c == 0
                return ("infinite", "solutions")
            else
                return ("no", "solution")
            end
        else
            # Linear equation: bx + c = 0
            x = -c / b
            return (x, x)  # Return same value twice to maintain tuple format
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Example usage:
# println(solve_quadratic(1, -5, 6))  # Should output (3.0, 2.0)
# println(solve_quadratic(1, 0, 1))   # Should output complex solutions
# println(solve_quadratic(1, -2, 1))  # Should output (1.0, 1.0)