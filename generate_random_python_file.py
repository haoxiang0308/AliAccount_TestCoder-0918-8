import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{filename}.py"

# Python code that demonstrates iteration similar to Ruby blocks
python_code = '''#!/usr/bin/env python3

# Define a list of elements (equivalent to Ruby array)
elements = ["apple", "banana", "cherry", "date", "elderberry"]

print("Using for loop (similar to Ruby each block) to iterate through list:")
for element in elements:
    print(element)

print("\\nUsing enumerate (similar to Ruby each_with_index block):")
for index, element in enumerate(elements):
    print(f"{index + 1}. {element}")

print("\\nUsing list comprehension (similar to Ruby map/collect block):")
capitalized = [element.capitalize() for element in elements]
print(f"Capitalized elements: {', '.join(capitalized)}")

print("\\nUsing list comprehension (similar to Ruby select block):")
long_elements = [element for element in elements if len(element) > 5]
print(f"Elements with length > 5: {', '.join(long_elements)}")

# Using lambda functions (similar to Ruby blocks)
print("\\nUsing lambda function to transform elements:")
squared_lengths = list(map(lambda x: len(x)**2, elements))
print(f"Squared lengths of elements: {squared_lengths}")
'''

# Generate random filename
random_filename = generate_random_filename()

# Write the code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(python_code)

print(f"Python script with iteration examples saved to: {random_filename}")

# Execute the generated file to verify it works
print("\\nExecuting the generated file:")
os.system(f"python3 {random_filename}")