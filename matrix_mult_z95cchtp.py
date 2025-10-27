import numpy as np

def main():
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of matrix multiplication (A * B):")
    print(result)
    print(f"\nResult shape: {result.shape}")
    
    # Additional example with defined matrices
    print("\n" + "="*50)
    print("Example with predefined matrices:")
    
    # Define specific matrices for demonstration
    mat1 = np.array([[1, 2, 3],
                     [4, 5, 6]])
    
    mat2 = np.array([[7, 8],
                     [9, 10],
                     [11, 12]])
    
    print("Matrix 1 (2x3):")
    print(mat1)
    print("\nMatrix 2 (3x2):")
    print(mat2)
    
    result2 = np.dot(mat1, mat2)
    print("\nResult of matrix multiplication (Mat1 * Mat2):")
    print(result2)
    print(f"\nResult shape: {result2.shape}")

if __name__ == "__main__":
    main()