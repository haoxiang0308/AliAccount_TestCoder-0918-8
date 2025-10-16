#!/usr/bin/env ruby

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using block to iterate through array and print elements:"
puts

# Using each block to iterate and print elements
elements.each do |element|
  puts element
end

puts
puts "Using block with index:"
puts

# Using each_with_index block to iterate and print elements with their index
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end