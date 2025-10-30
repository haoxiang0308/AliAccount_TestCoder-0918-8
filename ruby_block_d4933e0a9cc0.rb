#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Using each block to iterate through the array and print elements
puts "Using 'each' block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing 'each' block with curly braces:"
array.each { |element| puts element }

puts "\nUsing 'each_with_index' block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

# Additional example with transformation
puts "\nUsing 'map' block to transform elements:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"