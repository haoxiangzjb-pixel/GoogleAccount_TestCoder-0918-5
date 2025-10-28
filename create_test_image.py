import cv2
import numpy as np

# Create a simple test image with different colors and shapes
img = np.zeros((300, 300, 3), dtype=np.uint8)

# Add some colored rectangles and text
cv2.rectangle(img, (50, 50), (150, 150), (255, 0, 0), -1)  # Blue rectangle
cv2.rectangle(img, (100, 100), (200, 200), (0, 255, 0), -1)  # Green rectangle
cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)  # Red circle
cv2.putText(img, 'Test Image', (50, 250), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the test image
cv2.imwrite('test_image.jpg', img)
print("Test image created: test_image.jpg")