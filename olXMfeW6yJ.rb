#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate through the array and print elements
puts "Using each block to iterate:"
array.each do |element|
  puts element
end

puts "\nUsing map block to iterate and transform:"
doubled = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numeric values: #{doubled}"

puts "\nUsing select block to filter:"
words = array.select { |item| item.is_a?(String) }
puts "String elements: #{words}"