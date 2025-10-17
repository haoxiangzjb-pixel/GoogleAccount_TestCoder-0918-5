#!/usr/bin/env ruby

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using blocks:"
puts

# Using each block to iterate and print elements
elements.each do |element|
  puts element
end

puts
puts "Using block with index:"
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts
puts "Using map block to transform elements:"
capitalized = elements.map { |element| element.capitalize }
puts capitalized.join(', ')

puts
puts "Using select block to filter elements:"
long_names = elements.select { |element| element.length > 5 }
puts "Elements with more than 5 characters: #{long_names.join(', ')}"