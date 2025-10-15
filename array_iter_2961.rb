#!/usr/bin/env ruby

# Create an example array
fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Original array: #{fruits}"

puts "\nUsing each block to print elements:"
fruits.each do |fruit|
  puts fruit
end

puts "\nUsing each_with_index block to print elements with index:"
fruits.each_with_index do |fruit, index|
  puts "Index: #{index}, Fruit: #{fruit}"
end

puts "\nUsing map block to transform and print elements:"
capitalized = fruits.map { |fruit| fruit.capitalize }
puts "Capitalized fruits: #{capitalized}"

puts "\nUsing select block to filter and print fruits with length > 5:"
long_name_fruits = fruits.select { |fruit| fruit.length > 5 }
puts "Fruits with long names: #{long_name_fruits}"

puts "\nUsing a custom block to print formatted elements:"
fruits.each { |fruit| puts "I like #{fruit}s!" }