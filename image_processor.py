import cv2
import numpy as np
import os

# Load an image from file (replace 'path/to/your/image.jpg' with an actual image path if needed)
# For demonstration, we'll create a simple synthetic image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 0, 0]  # Blue color

# (GUI display removed for headless environment)
# print("Displaying image... (GUI not available in this environment)")

# Generate a random filename for the Python script
random_filename = f"image_script_{np.random.randint(10000, 99999)}.py"

# Save the *current script* (or a version of it) to the random filename
# For this example, we'll save a simplified version that just loads and saves an image
script_content = '''import cv2
import numpy as np

# Load an image from file
image = cv2.imread('path_to_image.jpg') # This line would need an actual path if loading a real file

# Create a simple synthetic image for demonstration
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 0, 0] # Blue color

# Save the image to a file
cv2.imwrite('output_image.jpg', image)
print("Image processed and saved by script: """ + random_filename + """')
'''

with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Image displayed and script saved as {random_filename}")