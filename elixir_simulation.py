import random
import string

# Simulate Elixir list operations

# Create a list
my_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filter the list to get only even numbers (like Enum.filter in Elixir)
filtered_list = [x for x in my_list if x % 2 == 0]

# Map the filtered list to square each number (like Enum.map in Elixir)
mapped_list = [x * x for x in filtered_list]

# Print the results
print("Original list:", my_list)
print("Filtered list (even numbers):", filtered_list)
print("Mapped list (squares of even numbers):", mapped_list)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=16))
filename = random_name + ".txt"

# Save results to the random-named file
with open(filename, 'w') as f:
    f.write(f"Original list: {my_list}\n")
    f.write(f"Filtered list (even numbers): {filtered_list}\n")
    f.write(f"Mapped list (squares of even numbers): {mapped_list}\n")

print(f"Results saved to: {filename}")