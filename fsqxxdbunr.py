import cv2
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
