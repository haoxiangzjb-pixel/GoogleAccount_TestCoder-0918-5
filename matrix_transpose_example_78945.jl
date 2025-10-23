# Julia code to create a matrix and perform transpose operation

# Create a sample matrix
A = [1 2 3; 4 5 6]

println("Original matrix A:")
display(A)

# Perform transpose operation
A_transpose = A'

println("\nTransposed matrix A':")
display(A_transpose)

# Create another example with a different matrix
B = [1 2; 3 4; 5 6]

println("\nOriginal matrix B:")
display(B)

# Perform transpose operation on B
B_transpose = B'

println("\nTransposed matrix B':")
display(B_transpose)

# Using the adjoint function (which is equivalent to ' operator for real matrices)
C = [7 8 9; 10 11 12]
println("\nOriginal matrix C:")
display(C)

C_transpose = adjoint(C)
println("\nTransposed matrix C' using adjoint function:")
display(C_transpose)