#!/usr/bin/env python3

# Define a list of elements (equivalent to Ruby array)
elements = ["apple", "banana", "cherry", "date", "elderberry"]

print("Using for loop (similar to Ruby each block) to iterate through list:")
for element in elements:
    print(element)

print("\nUsing enumerate (similar to Ruby each_with_index block):")
for index, element in enumerate(elements):
    print(f"{index + 1}. {element}")

print("\nUsing list comprehension (similar to Ruby map/collect block):")
capitalized = [element.capitalize() for element in elements]
print(f"Capitalized elements: {', '.join(capitalized)}")

print("\nUsing list comprehension (similar to Ruby select block):")
long_elements = [element for element in elements if len(element) > 5]
print(f"Elements with length > 5: {', '.join(long_elements)}")

# Using lambda functions (similar to Ruby blocks)
print("\nUsing lambda function to transform elements:")
squared_lengths = list(map(lambda x: len(x)**2, elements))
print(f"Squared lengths of elements: {squared_lengths}")
