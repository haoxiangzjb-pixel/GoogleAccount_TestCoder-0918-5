import cv2
import numpy as np
import os
import random
import string

def main():
    # Load an image (we'll create a simple test image since we don't know what images are available)
    # Create a simple test image if no image exists in the workspace
    test_image = np.zeros((300, 300, 3), dtype=np.uint8)
    test_image[:] = [255, 100, 50]  # Blue tinted image
    # Draw some shapes to make it more interesting
    cv2.rectangle(test_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(test_image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the test image to work with
    cv2.imwrite('test_image.png', test_image)
    
    # Load the image
    image = cv2.imread('test_image.png')
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the image window
    
    # Generate a random filename for the output image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"output_{random_name}.png"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved successfully as {output_filename}")
    else:
        print("Error saving image")

if __name__ == "__main__":
    main()