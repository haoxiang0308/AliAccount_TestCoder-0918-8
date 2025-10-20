#!/usr/bin/env ruby

# 使用Ruby块遍历数组并打印元素

# 创建一个示例数组
sample_array = ['apple', 'banana', 'cherry', 'date', 42, 3.14, true, false]

puts "原始数组: #{sample_array}"

puts "\n使用 do...end 块遍历数组："
sample_array.each do |element|
  puts "元素: #{element} (类型: #{element.class})"
end

puts "\n使用大括号块遍历数组："
sample_array.each { |element| puts "元素值: #{element}" }

puts "\n使用 map 方法和块转换数组："
doubled_numbers = [1, 2, 3, 4, 5].map { |num| num * 2 }
puts "原数字数组: [1, 2, 3, 4, 5]"
puts "翻倍后数组: #{doubled_numbers}"

puts "\n使用 select 方法和块过滤数组："
even_numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10].select { |num| num.even? }
puts "原数字数组: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]"
puts "偶数数组: #{even_numbers}"