# 创建一个矩阵
A = [1 2 3; 4 5 6]

println("原始矩阵 A:")
display(A)

# 对矩阵进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A':")
display(A_transpose)

# 验证转置操作
println("\n验证: A[1,2] = $(A[1,2]), A'[2,1] = $(A_transpose[2,1])")