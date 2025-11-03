#!/usr/bin/env elixir

# Create a list of numbers
original_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filter the list to get only even numbers
filtered_list = Enum.filter(original_list, fn x -> rem(x, 2) == 0 end)

# Map the filtered list to square each number
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Generate a random filename
random_filename = 
  10
  |> :crypto.strong_rand_bytes()
  |> Base.encode16()
  |> String.downcase()

# Create the output file path
output_file = "/workspace/#{random_filename}.txt"

# Prepare the content to write
content = """
Original list: #{inspect(original_list)}
Filtered list (even numbers only): #{inspect(filtered_list)}
Mapped list (squared values): #{inspect(mapped_list)}
"""

# Write the content to the file
File.write!(output_file, content)

IO.puts("Operations completed successfully!")
IO.puts("Original list: #{inspect(original_list)}")
IO.puts("Filtered list (even numbers only): #{inspect(filtered_list)}")
IO.puts("Mapped list (squared values): #{inspect(mapped_list)}")
IO.puts("Results saved to: #{output_file}")