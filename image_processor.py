import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def load_and_display_image(image_path):
    """
    Load an image and save this script with a random name
    (Skip display in headless environments)
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # For headless environments, we'll skip the display part
    # but still indicate that the script is designed to display the image
    print("Image would be displayed in a GUI window in a graphical environment")
    
    # Save this script with a random name
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write to the new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    
    # Optionally, create a sample image if one doesn't exist
    if not os.path.exists("sample_image.jpg"):
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(sample_img, 'Sample', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite("sample_image.jpg", sample_img)
        print("Created a sample image: sample_image.jpg")

if __name__ == "__main__":
    # Try to load a sample image, or create one if it doesn't exist
    image_path = "sample_image.jpg"
    if not os.path.exists(image_path):
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(sample_img, 'Sample', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(image_path, sample_img)
        print("Created a sample image: sample_image.jpg")
    
    load_and_display_image(image_path)