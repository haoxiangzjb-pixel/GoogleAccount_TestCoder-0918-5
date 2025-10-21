import random
import string
import os

def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    else:
        result = 1
        for i in range(2, n + 1):
            result *= i
        return result

def save_factorial_function_to_random_file():
    """
    Save the factorial function to a randomly named Python file.
    The filename will start with a letter to be a valid Python module name.
    
    Returns:
        str: The name of the file where the function was saved
    """
    # Generate a random filename that starts with a letter
    first_char = random.choice(string.ascii_lowercase)
    remaining_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=9))
    filename = f"{first_char}{remaining_chars}.py"
    
    # Create the content to save
    content = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    else:
        result = 1
        for i in range(2, n + 1):
            result *= i
        return result
'''
    
    # Write the function to the randomly named file
    with open(filename, 'w') as file:
        file.write(content)
    
    print(f"Factorial function saved to {filename}")
    return filename

# Example usage
if __name__ == "__main__":
    # Test the factorial function
    print(f"Factorial of 5: {factorial(5)}")
    
    # Save the function to a random file
    random_file = save_factorial_function_to_random_file()
    print(f"Function saved to: {random_file}")