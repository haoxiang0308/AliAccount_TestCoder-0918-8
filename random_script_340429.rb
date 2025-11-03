#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating through array using map block:"
doubled = array.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numeric values: #{doubled}"

puts "\nUsing custom block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end