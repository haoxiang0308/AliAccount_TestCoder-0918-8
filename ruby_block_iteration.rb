# Ruby script to iterate through an array using blocks and print elements

# Define an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating using each_with_index block:"
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = array.map do |element|
  element.capitalize
end
puts capitalized

puts "\nUsing select block to filter elements:"
long_names = array.select do |element|
  element.length > 5
end
puts long_names