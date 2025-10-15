import numpy as np

# Create two random matrices
A = np.random.rand(3, 4)
B = np.random.rand(4, 2)

print('Matrix A:')
print(A)
print()
print('Matrix B:')
print(B)

# Perform matrix multiplication
result = np.dot(A, B)
# Alternatively: result = A @ B

print()
print('Result of A * B:')
print(result)
