# Function to solve a linear equation of the form ax + b = 0
function solve_linear_equation(a, b)
    """
    Solves a linear equation of the form ax + b = 0
    Returns the solution x = -b/a
    """
    if a == 0
        if b == 0
            return "Infinite solutions (any x satisfies the equation)"
        else
            return "No solution (inconsistent equation)"
        end
    else
        return -b / a
    end
end

# Function to solve a system of linear equations Ax = b
function solve_linear_system(A, b)
    """
    Solves a system of linear equations Ax = b
    A is the coefficient matrix, b is the constant vector
    """
    try
        return A \ b  # Using Julia's built-in backslash operator for solving linear systems
    catch
        return "Error: Matrix is singular or system has no unique solution"
    end
end

# Example usage:
println("Linear equation solver")
println("For equation ax + b = 0, enter values for a and b:")

# Example 1: Simple linear equation
a = 2.0
b = -8.0
result = solve_linear_equation(a, b)
println("For equation $(a)x + $(b) = 0, x = $result")

# Example 2: Another linear equation
a = -3.0
b = 9.0
result = solve_linear_equation(a, b)
println("For equation $(a)x + $(b) = 0, x = $result")

# Example 3: System of linear equations
println("\nSystem of linear equations:")
A = [3.0 2.0; 1.0 -1.0]  # 3x + 2y = 7 and x - y = 1
b = [7.0, 1.0]
solution = solve_linear_system(A, b)
println("Solution to the system: $solution")