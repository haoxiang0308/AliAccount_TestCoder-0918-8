puts 'Using Ruby blocks to iterate through an array:'

# Create an array
fruits = ['apple', 'banana', 'orange', 'grape', 'kiwi']

# Using each block to print elements
puts '
Using each block:'
fruits.each do |fruit|
  puts "- #{fruit}"
end

# Using each_with_index block
puts '
Using each_with_index block:'
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end

# Using map block to transform elements
puts '
Using map block to capitalize elements:'
capitalized_fruits = fruits.map do |fruit|
  fruit.capitalize
end
puts capitalized_fruits

# Using select block to filter elements
puts '
Using select block to find fruits with length > 5:'
long_fruits = fruits.select do |fruit|
  fruit.length > 5
end
puts long_fruits
