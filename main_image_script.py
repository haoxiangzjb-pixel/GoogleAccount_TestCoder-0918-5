import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.py"

def main():
    # Load an image
    image_path = 'test_image.jpg'
    if not os.path.exists(image_path):
        print(f"Error: {image_path} not found!")
        return
    
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Skip display in headless environment
    print("Running in headless environment, skipping display...")
    display_success = False
    
    # Create a modified version of the image to save
    # In this case, we'll just flip the image horizontally
    flipped_image = cv2.flip(image, 1)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the flipped image with the random filename
    # Note: This will be a Python script file but will contain image data
    cv2.imwrite(random_filename.replace('.py', '.jpg'), flipped_image)
    
    # Also save the original script with the random name
    script_content = '''import cv2
import numpy as np

# This is a randomly named Python script that processes images
def process_image():
    # Load an image
    image = cv2.imread('test_image.jpg')
    if image is not None:
        print(f"Processing image with shape: {image.shape}")
        
        # Apply some transformations
        gray = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
        edges = cv2.Canny(gray, 50, 150)
        
        # Save processed image
        cv2.imwrite('processed_output.jpg', edges)
        print("Image processed and saved as processed_output.jpg")
    else:
        print("Could not load image")

if __name__ == "__main__":
    process_image()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Randomly named Python script saved as: {random_filename}")
    print(f"Modified image saved as: {random_filename.replace('.py', '.jpg')}")

if __name__ == "__main__":
    main()