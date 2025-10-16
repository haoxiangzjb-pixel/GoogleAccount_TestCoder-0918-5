import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image (using a placeholder - you can replace this with any image path)
    # For demonstration, let's create a simple image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the image window
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image.")

if __name__ == "__main__":
    main()