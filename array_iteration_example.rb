#!/usr/bin/env ruby

# Create an example array
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

puts "Original array: #{numbers}"

puts "\nUsing each block to print elements:"
numbers.each do |element|
  puts element
end

puts "\nUsing each block to print elements with index:"
numbers.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing map block to transform and print elements:"
doubled = numbers.map { |element| element * 2 }
puts "Doubled values: #{doubled}"

puts "\nUsing select block to filter and print even numbers:"
even_numbers = numbers.select { |element| element.even? }
puts "Even numbers: #{even_numbers}"

puts "\nUsing a custom block to print formatted elements:"
numbers.each { |element| puts "Number: #{element}" }