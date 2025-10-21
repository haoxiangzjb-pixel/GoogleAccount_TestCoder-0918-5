import cv2
import numpy as np

# Load an image
image = cv2.imread("sample_image.jpg")

if image is not None:
    print("Image loaded successfully")
    print(f"Image shape: {image.shape}")
    
    # Save the image with a new name
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    cv2.imwrite(f"{{random_name}}.jpg", image)
    print(f"Image also saved as: {{random_name}}.jpg")
else:
    print("Could not load image")
