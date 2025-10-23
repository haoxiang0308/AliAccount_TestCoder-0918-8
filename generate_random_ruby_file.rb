#!/usr/bin/env ruby

# Generate a random filename with .rb extension
def generate_random_filename
  chars = ('a'..'z').to_a + ('0'..'9').to_a
  filename = (1..10).map { chars.sample }.join
  "#{filename}.rb"
end

# Ruby code that uses blocks to iterate through an array
ruby_code = <<~CODE
  #!/usr/bin/env ruby

  # Define an array of elements
  elements = ["apple", "banana", "cherry", "date", "elderberry"]

  puts "Using each block to iterate through array:"
  elements.each do |element|
    puts element
  end

  puts "\nUsing each_with_index block:"
  elements.each_with_index do |element, index|
    puts "\#{index + 1}. \#{element}"
  end

  puts "\nUsing map/collect block:"
  capitalized = elements.map do |element|
    element.capitalize
  end
  puts "Capitalized elements: \#{capitalized.join(', ')}"

  puts "\nUsing select block:"
  long_elements = elements.select do |element|
    element.length > 5
  end
  puts "Elements with length > 5: \#{long_elements.join(', ')}"
CODE

# Generate random filename
random_filename = generate_random_filename

# Write the code to the randomly named file
File.write(random_filename, ruby_code)

puts "Ruby script with block iteration saved to: #{random_filename}"

# Optionally, execute the generated file to verify it works
puts "\nExecuting the generated file:"
system("ruby", random_filename)