# Create an array with fewer elements to reduce memory usage
arr = [5, 2, 8, 1, 9]

# Sort the array
sorted_arr = arr.sort

# Generate a random filename
random_filename = "sorted_array_#{rand(1000000)}.txt"

# Write the sorted array to the file
File.write(random_filename, sorted_arr.join(", "))

puts "Sorted array: #{sorted_arr}"
puts "Saved to file: #{random_filename}"