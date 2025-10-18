#!/usr/bin/env ruby

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through the array:"
elements.each do |element|
  puts element
end

puts "\nUsing each block with index:"
elements.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = elements.map { |element| element.capitalize }
puts capitalized

puts "\nUsing select block to filter elements:"
long_names = elements.select { |element| element.length > 5 }
puts long_names