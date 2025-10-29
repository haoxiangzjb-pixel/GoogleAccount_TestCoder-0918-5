import numpy as np

def demonstrate_matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Example")
    print("=" * 40)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A (2x3):")
    print(matrix_a)
    print("\nMatrix B (3x2):")
    print(matrix_b)
    
    # Perform matrix multiplication using np.dot()
    result_dot = np.dot(matrix_a, matrix_b)
    print("\nResult of A @ B using np.dot():")
    print(result_dot)
    
    # Alternative: using the @ operator (recommended for Python 3.5+)
    result_at = matrix_a @ matrix_b
    print("\nResult of A @ B using @ operator:")
    print(result_at)
    
    # Verify both methods give the same result
    print(f"\nBoth methods give same result: {np.array_equal(result_dot, result_at)}")
    
    # Create random matrices of compatible sizes
    print("\n" + "=" * 40)
    print("Random matrices example:")
    
    # Random 3x4 matrix
    random_a = np.random.rand(3, 4)
    # Random 4x2 matrix
    random_b = np.random.rand(4, 2)
    
    print("Random Matrix A (3x4):")
    print(np.round(random_a, 2))
    print("\nRandom Matrix B (4x2):")
    print(np.round(random_b, 2))
    
    # Multiply random matrices
    result_random = np.dot(random_a, random_b)
    print("\nResult of random A @ B:")
    print(np.round(result_random, 2))
    
    # Show matrix multiplication properties
    print("\n" + "=" * 40)
    print("Matrix multiplication properties:")
    
    # Create a square matrix to demonstrate associativity
    A = np.random.rand(3, 3)
    B = np.random.rand(3, 3)
    C = np.random.rand(3, 3)
    
    # (AB)C = A(BC) - Associative property
    left_assoc = (A @ B) @ C
    right_assoc = A @ (B @ C)
    print(f"Associative property holds: {np.allclose(left_assoc, right_assoc)}")
    
    # Demonstrate non-commutativity (in general AB ≠ BA)
    non_commutative_1 = A @ B
    non_commutative_2 = B @ A
    print(f"Commutative property does NOT hold (A@B ≠ B@A): {not np.allclose(non_commutative_1, non_commutative_2)}")

if __name__ == "__main__":
    demonstrate_matrix_multiplication()