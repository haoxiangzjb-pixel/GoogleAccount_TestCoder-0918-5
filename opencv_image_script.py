import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def main():
    # Load an image (using a placeholder path - you can change this)
    # If no image exists at the path, we'll create a sample image
    image_path = "sample_image.jpg"
    
    # Check if the image file exists
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}")
            # Create a sample image instead
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
            cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
            print("Created a sample image instead.")
        else:
            print(f"Loaded image from {image_path}")
    else:
        # Create a sample image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a sample image since no input image was found.")
    
    # Skip displaying the image in headless environment
    print("Image loaded/created successfully (skipping display in headless environment)")
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to a new file with random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_script_name}")

if __name__ == "__main__":
    main()