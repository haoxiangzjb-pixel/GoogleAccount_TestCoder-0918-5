import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def process_image(image_path):
    # Load an image from file
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Generate a random filename for saving as a .py file
    random_filename = generate_random_filename(".py")
    
    # Save the image data as a Python file containing the numpy array
    with open(random_filename, 'w') as f:
        f.write("# Image data saved as numpy array\n")
        f.write("import numpy as np\n\n")
        f.write(f"image_data = {repr(image.tolist())}\n")
        f.write("\n# To use the image data:\n")
        f.write("# import numpy as np\n")
        f.write("# import cv2\n")
        f.write("# restored_image = np.array(image_data, dtype=np.uint8)\n")
        f.write("# cv2.imshow('Restored Image', restored_image)\n")
        f.write("# cv2.waitKey(0)\n")
        f.write("# cv2.destroyAllWindows()\n")
    
    print(f"Image loaded from {image_path} and saved as Python code in {random_filename}")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple image if no input is provided
    # In a real scenario, you would provide an actual image path
    test_image = np.zeros((300, 300, 3), dtype=np.uint8)
    test_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Add some text to make it more interesting
    cv2.putText(test_image, 'Test Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the test image temporarily
    temp_path = "temp_test_image.jpg"
    cv2.imwrite(temp_path, test_image)
    
    # Process the test image
    process_image(temp_path)
    
    # Clean up the temporary image
    if os.path.exists(temp_path):
        os.remove(temp_path)