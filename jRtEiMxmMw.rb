#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5, 'Ruby', 'blocks']

# 使用each块遍历数组并打印每个元素
puts "遍历数组中的元素："
array.each do |element|
  puts element
end

# 另一种使用块的方式
puts "\n使用另一种语法遍历："
array.each { |element| puts "元素: #{element}" }

# 使用map块处理数组元素
puts "\n使用map块将数组元素转换为字符串："
string_array = array.map { |element| element.to_s }
string_array.each { |element| puts element }
