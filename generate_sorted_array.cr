# Generate an array, sort it, and save it to a file with a random name

# Create an array with random integers
array = Array.new(10) { rand(1..100) }

puts "Original array: #{array}"

# Sort the array
sorted_array = array.sort

puts "Sorted array: #{sorted_array}"

# Generate a random filename
random_filename = "array_#{rand(1000..9999)}.txt"

# Write the sorted array to the file
File.write(random_filename, sorted_array.join(", "))

puts "Sorted array saved to #{random_filename}"