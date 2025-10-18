#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate through the array and print elements
puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nUsing block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing select block to filter elements:"
strings_only = array.select { |item| item.is_a?(String) }
puts "String elements: #{strings_only}"