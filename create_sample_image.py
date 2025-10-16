import cv2
import numpy as np

# Create a sample image with OpenCV
img = np.zeros((300, 300, 3), dtype=np.uint8)
# Draw a colored rectangle
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
# Add some text
cv2.putText(img, 'Sample Image', (80, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the sample image
cv2.imwrite('sample_image.jpg', img)
print("Sample image created: sample_image.jpg")