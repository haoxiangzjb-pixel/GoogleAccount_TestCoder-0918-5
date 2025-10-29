"""
OpenCV Image Processing Script
This script loads an image, displays it, and saves it.
"""
import cv2
import numpy as np
import random
import string

def load_display_save_image(image_path):
    """Load an image, display it (if in GUI environment), and save it"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded with shape: {img.shape}")
    
    # Display the image if in a GUI environment
    try:
        cv2.imshow('Loaded Image', img)
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display image (possibly running in headless environment)")
    
    # Generate a random filename to save the image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    output_path = f"{{random_name}}.jpg"
    
    # Save the image
    cv2.imwrite(output_path, img)
    print(f"Image saved as: {{output_path}}")

# Example usage:
# load_display_save_image("your_image.jpg")
