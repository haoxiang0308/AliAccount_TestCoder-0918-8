#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组："
array.each do |element|
  puts element
end

puts "\n使用块遍历数组的另一种方式："
# 也可以使用大括号形式的块
array.each { |element| puts "元素: #{element}" }