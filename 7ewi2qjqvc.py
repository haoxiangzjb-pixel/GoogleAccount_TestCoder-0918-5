import cv2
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
