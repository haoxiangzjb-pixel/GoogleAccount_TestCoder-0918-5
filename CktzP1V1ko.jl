# 创建一个矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个随机矩阵并转置
println("\n使用随机数创建的矩阵:")
random_matrix = rand(1:10, 3, 4)
display(random_matrix)

println("\n随机矩阵的转置:")
display(transpose(random_matrix))