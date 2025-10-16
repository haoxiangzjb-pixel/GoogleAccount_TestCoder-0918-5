import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

# Load an image from file
image_path = 'sample_image.jpg'  # Using the sample image we created
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    # Generate a random filename and save the image
    random_filename = generate_random_filename()
    cv2.imwrite(random_filename, image)
    
    print(f"Image loaded from {image_path}")
    print(f"Image saved with random filename: {random_filename}")