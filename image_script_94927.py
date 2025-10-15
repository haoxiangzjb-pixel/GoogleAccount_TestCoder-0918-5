import cv2
import numpy as np

# Load an image from file
image = cv2.imread('path_to_image.jpg') # This line would need an actual path if loading a real file

# Create a simple synthetic image for demonstration
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 0, 0] # Blue color

# Save the image to a file
cv2.imwrite('output_image.jpg', image)
print("Image processed and saved by script: """ + random_filename + """')
