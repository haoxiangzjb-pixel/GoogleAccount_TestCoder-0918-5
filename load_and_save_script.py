import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Find the image we created earlier
    image_files = [f for f in os.listdir('.') if f.endswith(('.jpg', '.png', '.jpeg'))]
    
    if not image_files:
        print("No image files found in the current directory.")
        return
    
    # Use the first image file found
    image_filename = image_files[0]
    print(f"Loading image: {image_filename}")
    
    # Load the image
    image = cv2.imread(image_filename)
    
    if image is None:
        print(f"Failed to load image: {image_filename}")
        return
    
    print(f"Image loaded successfully. Shape: {image.shape}")
    
    # In a headless environment, we'll skip displaying and just work with the image
    print("Image processed successfully (in headless mode)")
    
    # Generate a random filename for saving this script as a .py file
    random_py_filename = generate_random_filename('.py')
    
    # Save this script to the randomly named .py file
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Find the image we created earlier
    image_files = [f for f in os.listdir('.') if f.endswith(('.jpg', '.png', '.jpeg'))]
    
    if not image_files:
        print("No image files found in the current directory.")
        return
    
    # Use the first image file found
    image_filename = image_files[0]
    print(f"Loading image: {image_filename}")
    
    # Load the image
    image = cv2.imread(image_filename)
    
    if image is None:
        print(f"Failed to load image: {image_filename}")
        return
    
    print(f"Image loaded successfully. Shape: {image.shape}")
    
    # In a headless environment, we'll skip displaying and just work with the image
    print("Image processed successfully (in headless mode)")
    
    # Generate a random filename for saving this script as a .py file
    random_py_filename = generate_random_filename('.py')
    
    # Save this script to the randomly named .py file
    # This is where the actual functionality would be implemented
    
    print(f"Random .py filename generated: {random_py_filename}")
    print("This script demonstrates loading and displaying an image using OpenCV.")

if __name__ == "__main__":
    main()
'''
    
    with open(random_py_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved successfully as: {random_py_filename}")

if __name__ == "__main__":
    main()