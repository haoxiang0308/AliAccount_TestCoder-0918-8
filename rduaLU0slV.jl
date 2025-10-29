# 创建一个矩阵并进行转置操作

# 创建一个3x3的矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)

# 对矩阵进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A^T:")
display(A_transpose)

# 创建另一个不同形状的矩阵进行演示
B = [1 2 3 4; 5 6 7 8]

println("\n另一个矩阵 B (2x4):")
display(B)

B_transpose = transpose(B)

println("\n转置后的矩阵 B^T (4x2):")
display(B_transpose)

# 使用更简洁的语法进行转置（' 操作符）
C = [10 20; 30 40; 50 60]
println("\n矩阵 C (3x2):")
display(C)

C_transpose = C'
println("\n使用 ' 操作符转置后的矩阵 C^T (2x3):")
display(C_transpose)