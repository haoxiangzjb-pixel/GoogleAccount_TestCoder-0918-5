import cv2

# Check if the randomly named image is valid
image = cv2.imread('fsqxxdbunr.jpg')
if image is not None:
    print(f"Randomly named image loaded successfully with shape: {image.shape}")
else:
    print("Failed to load the randomly named image")