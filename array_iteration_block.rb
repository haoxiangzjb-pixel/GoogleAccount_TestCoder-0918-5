#!/usr/bin/env ruby

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate through the array and print each element
puts "Iterating through array using a block:"
elements.each do |element|
  puts element
end

puts "\nUsing another approach with block:"
# Alternative way using a block with the array
['red', 'green', 'blue'].each { |color| puts "Color: #{color}" }