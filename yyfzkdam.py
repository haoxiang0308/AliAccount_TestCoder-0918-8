#!/usr/bin/env python3

# Create an example array (list in Python)
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using a function that acts like a block to iterate through the array and print elements
print("Iterating through array using a function (similar to Ruby block):")
def print_element(element):
    print(element)

# Apply the function to each element (similar to Ruby's each block)
for element in array:
    print_element(element)

print("\nUsing enumerate to get both index and element (similar to Ruby's each_with_index):")
for index, element in enumerate(array):
    print(f"Index {index}: {element}")

print("\nUsing list comprehension to transform elements (similar to Ruby's map block):")
doubled_numbers = [num * 2 for num in array if isinstance(num, (int, float))]
print(f"Doubled numbers: {doubled_numbers}")

print("\nUsing list comprehension to filter elements (similar to Ruby's select block):")
strings_only = [item for item in array if isinstance(item, str)]
print(f"String elements: {strings_only}")

print("\nUsing lambda function with map (similar to Ruby's map block):")
numbers = [x for x in array if isinstance(x, (int, float))]
doubled_with_lambda = list(map(lambda num: num * 2, numbers))
print(f"Doubled numbers using lambda: {doubled_with_lambda}")