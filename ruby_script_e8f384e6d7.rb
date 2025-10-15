# Ruby script to iterate through an array using blocks
my_array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Iterating through array using each block:'
my_array.each do |element|
  puts element
end

puts '
Using map block to transform elements:'
uppercase_array = my_array.map { |element| element.upcase }
puts uppercase_array

puts '
Using select block to filter elements:'
elements_with_a = my_array.select { |element| element.include?('a') }
puts elements_with_a