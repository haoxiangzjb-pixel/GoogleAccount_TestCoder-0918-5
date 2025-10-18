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
    
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Optionally save the loaded image to a new file
    output_path = 'output_image.jpg'
    cv2.imwrite(output_path, image)
    print(f"Image saved as {output_path}")

if __name__ == "__main__":
    main()