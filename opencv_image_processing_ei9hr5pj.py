import cv2
import numpy as np
import os
import sys

def main():
    # Load an image from file
    image_path = 'sample_image.jpg'
    
    # Check if the image file exists
    if not os.path.exists(image_path):
        print(f"Image file {image_path} does not exist.")
        # Create a sample image if it doesn't exist
        print("Creating a sample image...")
        img = np.random.randint(0, 255, (300, 300, 3), dtype=np.uint8)
        cv2.imwrite(image_path, img)
        print(f"Sample image created: {image_path}")
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Could not load image from {image_path}")
        sys.exit(1)
    
    print(f"Image loaded successfully. Shape: {image.shape}")
    
    # Since we're in a headless environment, we'll skip displaying the image
    # and instead process it in some way (e.g., convert to grayscale)
    gray_image = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
    print("Image converted to grayscale")
    
    # Save the processed image
    output_path = 'processed_output.jpg'
    cv2.imwrite(output_path, gray_image)
    print(f"Processed image saved as {output_path}")
    
    # Also save the original loaded image to another file
    original_output_path = 'original_output.jpg'
    cv2.imwrite(original_output_path, image)
    print(f"Original image saved as {original_output_path}")

if __name__ == "__main__":
    main()