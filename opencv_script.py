import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image (since we don't know if a specific image exists)
    # This creates a colored pattern for demonstration
    height, width = 400, 600
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Add some colorful shapes for visual interest
    cv2.rectangle(image, (50, 50), (200, 200), (255, 0, 0), -1)  # Blue rectangle
    cv2.circle(image, (300, 150), 75, (0, 255, 0), -1)  # Green circle
    cv2.line(image, (0, 300), (600, 300), (0, 0, 255), 5)  # Red line
    
    # In a headless environment, we'll skip displaying and just save the image
    print("Created an image with colored shapes")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    main()