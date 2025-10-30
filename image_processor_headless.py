import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (replace 'sample_image.jpg' with your image path)
    sample_image_path = 'sample_image.jpg'
    
    # Load the image
    img = cv2.imread(sample_image_path)
    
    if img is None:
        print(f"Error: Could not load image from {sample_image_path}")
        return
    
    print(f"Loaded image with shape: {img.shape}")
    
    # In a headless environment, we'll skip displaying the image
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    print(f"Saving this script as: {random_filename}")
    
    # Read the content of the current script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()