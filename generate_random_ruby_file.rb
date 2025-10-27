#!/usr/bin/env ruby

# 生成随机文件名
def generate_random_filename
  chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
  filename = ""
  10.times { filename << chars.sample }
  filename + ".rb"
end

# 创建随机命名的.rb文件
random_filename = generate_random_filename

# Ruby代码：使用块遍历数组并打印元素
ruby_code = <<~'RUBY'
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
RUBY

# 将代码写入随机命名的文件
File.open(random_filename, 'w') do |file|
  file.write(ruby_code)
end

puts "已创建随机命名的Ruby文件: #{random_filename}"

# 运行生成的文件
puts "\\n运行生成的Ruby文件："
system("ruby", random_filename)