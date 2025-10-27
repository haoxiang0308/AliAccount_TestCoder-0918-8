import random

def process_numbers(numbers):
    """Process a list of numbers by squaring each and filtering those greater than 10"""
    return [x * x for x in numbers if x * x > 10]

# Sample list of numbers to process
original_numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Process the numbers
processed_numbers = process_numbers(original_numbers)

# Display the results
print(f"Original numbers: {original_numbers}")
print(f"Processed numbers: {processed_numbers}")

# Create a random filename
random_filename = f"processed_numbers_{random.randint(10000, 99999)}.txt"

# Save the processed numbers to a file with random name
with open(random_filename, 'w') as f:
    f.write(f"Original: {original_numbers}\n")
    f.write(f"Processed: {processed_numbers}\n")

print(f"Results saved to file: {random_filename}")