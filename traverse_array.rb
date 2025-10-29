#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组："
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组（带索引）："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end

# 使用select块筛选元素（例如，只选择数字）
puts "\n使用select块筛选数字元素："
numbers = array.select { |element| element.is_a?(Numeric) }
numbers.each { |num| puts num }

# 使用map块转换元素（将数字元素乘以2）
puts "\n使用map块转换数字元素（乘以2）："
transformed = array.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    element
  end
end

transformed.each { |element| puts element }