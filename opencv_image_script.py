import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.py'):
    """Generate a random filename with the specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def create_opencv_script():
    """Create and save a Python script with OpenCV functionality to a randomly named .py file"""
    # Create a sample image
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color
    
    # Save the sample image with a proper extension
    cv2.imwrite('sample_image.jpg', sample_img)
    print("Sample image created: sample_image.jpg")
    
    # Now create the OpenCV script with functionality to load, display, and save
    script_content = '''\"\"\"
OpenCV Image Processing Script
This script loads an image, displays it, and saves it.
\"\"\"
import cv2
import numpy as np
import random
import string

def load_display_save_image(image_path):
    \"\"\"Load an image, display it (if in GUI environment), and save it\"\"\"
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded with shape: {img.shape}")
    
    # Display the image if in a GUI environment
    try:
        cv2.imshow('Loaded Image', img)
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display image (possibly running in headless environment)")
    
    # Generate a random filename to save the image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    output_path = f"{{random_name}}.jpg"
    
    # Save the image
    cv2.imwrite(output_path, img)
    print(f"Image saved as: {{output_path}}")

# Example usage:
# load_display_save_image("your_image.jpg")
'''

    # Generate a random filename for the script
    random_script_name = generate_random_filename('.py')
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"OpenCV script created: {random_script_name}")
    return random_script_name

if __name__ == "__main__":
    # Create and save the OpenCV script with random name
    script_name = create_opencv_script()
    print(f"Successfully created OpenCV script: {script_name}")