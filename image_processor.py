import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (replace 'sample_image.jpg' with your image path)
    # For demonstration purposes, we'll create a sample image if one doesn't exist
    sample_image_path = 'sample_image.jpg'
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        print("Sample image not found, creating a sample image...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
    
    # Load the image
    img = cv2.imread(sample_image_path)
    
    if img is None:
        print(f"Error: Could not load image from {sample_image_path}")
        return
    
    print(f"Loaded image with shape: {img.shape}")
    
    # Try to display the image (will fail in headless environments)
    try:
        cv2.imshow('Loaded Image', img)
        
        # Wait for a key press and then close the window
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image in this environment (headless): {e}")
        print("Continuing with saving the script...")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    print(f"Saving this script as: {random_filename}")
    
    # Read the content of the current script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()