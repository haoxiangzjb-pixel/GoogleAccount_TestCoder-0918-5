# Basic Array Operations in Julia

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Using different array
random_arr = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Demonstrating operations on 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\nMatrix: ")
display(matrix)
println("Sum of matrix: ", sum(matrix))
println("Mean of matrix: ", mean(matrix))