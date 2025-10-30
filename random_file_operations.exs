# Create a list in Elixir
my_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filter the list to get only even numbers
filtered_list = Enum.filter(my_list, fn x -> rem(x, 2) == 0 end)

# Map the filtered list to square each number
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Print the results
IO.puts "Original list: #{inspect(my_list)}"
IO.puts "Filtered list (even numbers): #{inspect(filtered_list)}"
IO.puts "Mapped list (squares of even numbers): #{inspect(mapped_list)}"

# Generate a random filename
random_name = :crypto.strong_rand_bytes(16) |> Base.encode16() |> String.slice(0, 16)
filename = random_name <> ".txt"

# Save results to the random-named file
File.write(filename, """Original list: #{inspect(my_list)}
Filtered list (even numbers): #{inspect(filtered_list)}
Mapped list (squares of even numbers): #{inspect(mapped_list)}
""")

IO.puts "Results saved to: #{filename}"