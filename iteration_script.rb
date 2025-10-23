#!/usr/bin/env ruby

# Define an array of elements
elements = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through array:"
elements.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing map/collect block:"
capitalized = elements.map do |element|
  element.capitalize
end
puts "Capitalized elements: #{capitalized.join(', ')}"

puts "\nUsing select block:"
long_elements = elements.select do |element|
  element.length > 5
end
puts "Elements with length > 5: #{long_elements.join(', ')}"