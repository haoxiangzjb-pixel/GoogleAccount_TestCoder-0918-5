# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional array operations
array_length = length(arr)
println("Length of array: ", array_length)

array_maximum = maximum(arr)
println("Maximum value in array: ", array_maximum)

array_minimum = minimum(arr)
println("Minimum value in array: ", array_minimum)

# Calculate the product of all elements
array_product = prod(arr)
println("Product of array elements: ", array_product)

# Square each element in the array
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Create a 2D array and perform operations
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D Array (Matrix):")
println(matrix)

# Sum of all elements in 2D array
matrix_sum = sum(matrix)
println("Sum of all elements in matrix: ", matrix_sum)

# Mean of all elements in 2D array
matrix_mean = mean(matrix)
println("Mean of all elements in matrix: ", matrix_mean)

println("Script completed successfully!")