#!/usr/bin/env ruby

# Array to iterate through
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers: #{squared_numbers}"

puts "\nUsing select block to filter elements:"
numbers = array.select { |item| item.is_a?(Numeric) }
puts "Numeric elements: #{numbers}"