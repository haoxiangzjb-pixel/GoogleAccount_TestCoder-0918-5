# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)
# Alternative syntax: transposed_matrix = matrix'

println("Transposed Matrix:")
display(transposed_matrix)
println()

# Create another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("Original Matrix 2 (2x4):")
display(matrix2)
println()

transposed_matrix2 = transpose(matrix2)

println("Transposed Matrix 2 (4x2):")
display(transposed_matrix2)
println()

# Demonstrate that transpose of transpose gives original matrix
double_transpose = transpose(transpose(matrix))
println("Double transpose of first matrix (should equal original):")
display(double_transpose)
println()

# Check if original matrix equals double transpose
println("Original matrix == double transpose: ", matrix == double_transpose)