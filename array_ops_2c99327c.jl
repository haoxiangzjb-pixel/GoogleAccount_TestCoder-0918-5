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
println("Maximum value: ", array_maximum)

array_minimum = minimum(arr)
println("Minimum value: ", array_minimum)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Create another array and perform operations between arrays
arr2 = [2, 4, 6, 8, 10]
println("\nSecond array: ", arr2)

# Element-wise addition
sum_arrays = arr[1:length(arr2)] .+ arr2
println("Element-wise addition (first 5 elements): ", sum_arrays)

# Element-wise multiplication
mult_arrays = arr[1:length(arr2)] .* arr2
println("Element-wise multiplication (first 5 elements): ", mult_arrays)