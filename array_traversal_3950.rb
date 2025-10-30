#!/usr/bin/env ruby

# 创建一个示例数组
arr = [1, 2, 3, 4, 5, "hello", "world", 3.14]

# 使用 each 块遍历数组并打印每个元素
puts "使用 each 块遍历数组:"
arr.each do |element|
  puts element
end

puts "\n使用 times 块遍历数组索引:"
arr.length.times do |i|
  puts "索引 #{i}: #{arr[i]}"
end

puts "\n使用 map 块处理数组元素:"
doubled = arr.select { |x| x.is_a?(Numeric) }.map { |x| x * 2 }
puts "数字元素的两倍: #{doubled}"

puts "\n使用 select 块筛选字符串元素:"
strings = arr.select { |x| x.is_a?(String) }
puts "字符串元素: #{strings}"