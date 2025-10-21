import cv2
import numpy as np
import os
import random
import string

def main():
    # Create a sample image if no image exists
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the sample image
    sample_path = 'sample_image.jpg'
    cv2.imwrite(sample_path, sample_image)
    
    # Load the image
    image = cv2.imread(sample_path)
    
    if image is None:
        print("Error: Could not load image")
        return
    
    # Skip displaying the image since we're in a headless environment
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename for the image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Failed to save image")
    
    # As requested, also save a randomly named .py file with the OpenCV code
    random_py_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"
    
    # Content for the randomly named .py file
    py_content = '''import cv2
import numpy as np

# Load an image
image = cv2.imread("sample_image.jpg")

if image is not None:
    print("Image loaded successfully")
    print(f"Image shape: {image.shape}")
    
    # Save the image with a new name
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    cv2.imwrite(f"{{random_name}}.jpg", image)
    print(f"Image also saved as: {{random_name}}.jpg")
else:
    print("Could not load image")
'''
    
    # Write the content to the randomly named .py file
    with open(random_py_name, 'w') as f:
        f.write(py_content)
    
    print(f"Randomly named .py file created: {random_py_name}")

if __name__ == "__main__":
    main()