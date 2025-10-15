import numpy as np

def perform_matrix_multiplication():
    """
    This function creates two random matrices and performs matrix multiplication on them.
    """
    print("Matrix Multiplication using NumPy")
    print("="*35)
    
    # Create two random matrices
    # Matrix A: 3x4
    matrix_a = np.random.randint(1, 10, size=(3, 4))
    print("Matrix A (3x4):")
    print(matrix_a)
    print()
    
    # Matrix B: 4x2
    matrix_b = np.random.randint(1, 10, size=(4, 2))
    print("Matrix B (4x2):")
    print(matrix_b)
    print()
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternatively: result = matrix_a @ matrix_b
    
    print("Result of A @ B (3x2):")
    print(result)
    print()
    
    # Verify dimensions
    print(f"Shape of A: {matrix_a.shape}")
    print(f"Shape of B: {matrix_b.shape}")
    print(f"Shape of result: {result.shape}")
    
    return result

if __name__ == "__main__":
    result_matrix = perform_matrix_multiplication()