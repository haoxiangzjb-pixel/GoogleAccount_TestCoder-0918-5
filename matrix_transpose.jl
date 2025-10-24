# 创建一个矩阵并进行转置操作
println("创建一个3x3的矩阵:")

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]
println(matrix)

println("\n矩阵的转置:")
# 进行转置操作
transposed_matrix = transpose(matrix)
println(transposed_matrix)

println("\n使用 ' operator 进行转置:")
# 也可以使用 ' 操作符进行转置
transposed_matrix2 = matrix'
println(transposed_matrix2)

# 创建一个非方阵来展示转置效果
println("\n创建一个2x4的矩阵:")
rect_matrix = [1 2 3 4; 5 6 7 8]
println(rect_matrix)

println("\n2x4矩阵的转置(变成4x2):")
rect_transposed = transpose(rect_matrix)
println(rect_transposed)