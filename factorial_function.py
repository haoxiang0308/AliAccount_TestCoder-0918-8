import random
import string

def factorial(n):
    """
    Calculate the factorial of a given number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Generate a random filename
def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    # Ensure the filename starts with a letter (not a digit) to make it a valid Python module name
    random_name = random.choice(string.ascii_lowercase) + ''.join(random.choice(letters) for _ in range(9))
    return f"{random_name}.py"

# Save the factorial function to a randomly named file
def save_factorial_function():
    """Save the factorial function to a randomly named file"""
    random_filename = generate_random_filename()
    
    # The function code as a string
    function_code = '''def factorial(n):
    """
    Calculate the factorial of a given number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result'''

    with open(random_filename, 'w') as file:
        file.write(function_code)
    
    print(f"Factorial function saved to {random_filename}")
    return random_filename

# Example usage
if __name__ == "__main__":
    # Test the factorial function
    print("Testing factorial function:")
    for i in range(6):
        print(f"{i}! = {factorial(i)}")
    
    # Save to random file
    random_file = save_factorial_function()