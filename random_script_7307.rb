# Ruby script to iterate through an array using blocks and print elements

# Define an array
arr = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Method 1: Using each block to iterate and print
puts "Using each block:"
arr.each do |element|
  puts element
end

puts "\nUsing each block with curly braces:"
# Method 2: Using each with curly braces
arr.each { |element| puts element }

puts "\nUsing map block (with side effect of printing):"
# Method 3: Using map block (though typically used for transformations)
arr.map { |element| puts element }

puts "\nUsing times block to iterate by index:"
# Method 4: Using times block to iterate by index
arr.length.times { |i| puts "Index #{i}: #{arr[i]}" }