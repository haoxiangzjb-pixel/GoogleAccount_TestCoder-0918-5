#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Method 1: Using .each block to iterate and print elements
puts "Using .each block:"
array.each do |element|
  puts element
end

puts "\nUsing .each with a block in one line:"
array.each { |element| puts element }

# Method 2: Using .map to transform and print elements
puts "\nUsing .map to transform elements:"
doubled = array.select { |element| element.is_a?(Numeric) }.map { |element| element * 2 }
puts "Doubled numeric values: #{doubled}"

# Method 3: Using .each_with_index to print elements with their index
puts "\nUsing .each_with_index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end