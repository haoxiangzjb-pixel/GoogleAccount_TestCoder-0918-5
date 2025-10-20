#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组（显示索引和值）:"
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end

puts "\n使用select和each块遍历偶数:"
even_numbers = array.select { |element| element.is_a?(Numeric) && element % 2 == 0 }
even_numbers.each do |element|
  puts "偶数: #{element}"
end

puts "\n使用map块转换数组并打印结果:"
doubled = array.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    "#{element}_modified"
  end
end
doubled.each do |element|
  puts element
end