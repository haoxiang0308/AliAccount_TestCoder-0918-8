import random
import string

# Create an array with elements
arr = [5, 2, 8, 1, 9, 3, 7, 4, 6]

print(f"Original array: {arr}")

# Sort the array
sorted_arr = sorted(arr)

print(f"Sorted array: {sorted_arr}")

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_uppercase, k=10))
filename = f"{random_name}.txt"

# Write the sorted array to the file
with open(filename, 'w') as f:
    f.write(', '.join(map(str, sorted_arr)))

print(f"Sorted array saved to file: {filename}")