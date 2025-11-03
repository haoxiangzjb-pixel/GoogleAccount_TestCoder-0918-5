# Create a sample matrix
A = [1 2 3; 4 5 6; 7 8 9]

# Perform transpose operation
A_transposed = transpose(A)

# Display the original and transposed matrices
println("Original Matrix A:")
display(A)
println("\nTransposed Matrix A':")
display(A_transposed)

# Alternative syntax for transpose
A_transposed_alt = A'
println("\nTransposed using ' operator:")
display(A_transposed_alt)