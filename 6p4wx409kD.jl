# Create a 3x3 matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix A:")
display(A)

# Transpose the matrix
A_transposed = transpose(A)

println("\nTransposed matrix A':")
display(A_transposed)

# Alternative way to transpose using the ' operator
A_transposed_alt = A'

println("\nTransposed matrix A' (using ' operator):")
display(A_transposed_alt)

# Create a random matrix and transpose it
B = rand(3, 4)  # 3x4 random matrix

println("\nRandom matrix B:")
display(B)

B_transposed = B'  # Transpose of random matrix

println("\nTransposed random matrix B':")
display(B_transposed)