import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Create the OpenCV script content
opencv_script = '''import cv2
import numpy as np

# Load an image from file
image_path = 'sample_image.jpg'
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print("Image loaded successfully")
    
    # Generate a random filename and save the image
    import random
    import string
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    random_filename = f"{random_name}.jpg"
    
    cv2.imwrite(random_filename, image)
    print(f"Image saved with random filename: {random_filename}")
'''

# Generate a random filename for the Python script
random_py_filename = generate_random_filename()

# Write the OpenCV script to the randomly named Python file
with open(random_py_filename, 'w') as f:
    f.write(opencv_script)

print(f"OpenCV Python script saved to randomly named file: {random_py_filename}")
print("The script will load an image, and save it with a random filename.")