#!/usr/bin/env ruby

# Randomly named Ruby script using blocks to iterate arrays
animals = ["cat", "dog", "bird", "fish"]

puts "Animals list:"
animals.each { |animal| puts "- #{animal}" }

squares = [1, 4, 9, 16, 25]
puts "\nSquare roots:"
squares.each do |square|
  puts "sqrt(#{square}) = #{Math.sqrt(square).to_i}"
end