import random
import string
from typing import List, Tuple

def process_numbers(numbers: List[int]) -> Tuple[int, float, int, int, int, int]:
    """Simulate F# number processing functionality"""
    sum_val = sum(numbers)
    average = sum_val / len(numbers)
    max_val = max(numbers)
    min_val = min(numbers)
    even_count = len([x for x in numbers if x % 2 == 0])
    odd_count = len([x for x in numbers if x % 2 != 0])
    
    return sum_val, average, max_val, min_val, even_count, odd_count

def generate_random_filename(extension: str = ".txt") -> str:
    """Generate a random filename"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def main():
    # Sample list of numbers to process (similar to the F# version)
    numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25]
    
    # Process the numbers
    sum_val, avg, max_val, min_val, even_count, odd_count = process_numbers(numbers)
    
    # Create output content similar to what the F# program would produce
    output_content = f"""Original list: {numbers}
Sum: {sum_val}
Average: {avg:.2f}
Maximum: {max_val}
Minimum: {min_val}
Count of even numbers: {even_count}
Count of odd numbers: {odd_count}
Squared numbers: {[x * x for x in numbers]}
Numbers greater than 5: {[x for x in numbers if x > 5]}
"""
    
    # Generate a random filename
    random_filename = generate_random_filename(".fsx")  # Using .fsx extension to indicate it's simulating F# code
    
    # Write the output to the file with the random name
    with open(random_filename, 'w') as f:
        f.write("// F# program output simulation\n")
        f.write(output_content)
        f.write("\n// This file simulates the output of an F# program that processes a list of numbers\n")
    
    print(f"F# program simulation completed. Output saved to: {random_filename}")
    print(output_content)

if __name__ == "__main__":
    main()