import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return random_name + ext

def load_and_display_image(image_path=None):
    """
    Load an image using OpenCV (create a sample if none provided).
    In a headless environment, we'll skip the display part.
    """
    # If no image path is provided, create a sample image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or found. Creating a sample image...")
        # Create a sample image (300x300 with RGB channels)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw some shapes to make it interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
        cv2.putText(img, 'Sample Image', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead...")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
            cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)
            cv2.putText(img, 'Sample Image', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)

    # Since we're likely in a headless environment, we'll skip displaying the image
    print("Image loaded/created successfully (display skipped in headless environment).")

    return img

def main():
    print("OpenCV Image Loading and Display Script")
    
    # Load and display an image
    img = load_and_display_image()
    
    # Generate a random filename for this script
    random_script_name = generate_random_filename('.py')
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to a new file with the random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_script_name}")

if __name__ == "__main__":
    main()