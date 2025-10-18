#!/usr/bin/env ruby

# Define an array of elements
fruits = ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "honeydew"]

# Using each block to iterate through the array and print each element
puts "Using each block to iterate through the array:"
fruits.each do |fruit|
  puts fruit
end

puts "\nUsing another block form:"
# Using the curly brace syntax for blocks
numbers = [1, 2, 3, 4, 5]
numbers.each { |num| puts "Number: #{num}" }

puts "\nUsing map block to transform elements:"
# Using map block to transform elements
squares = [1, 2, 3, 4, 5].map { |n| n * n }
squares.each { |square| puts "Square: #{square}" }