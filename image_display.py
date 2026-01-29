import cv2
import random
import string

# Load and display an image
image = cv2.imread('input.jpg')
if image is None:
    print("Error: Could not load image 'input.jpg'")
else:
    cv2.imshow('Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()

# Save to a randomly named .py file
random_name = ''.join(random.choices(string.ascii_lowercase, k=8))
output_file = f"{random_name}.py"

with open(output_file, 'w') as f:
    f.write("# Randomly generated Python file\n")
    f.write("import cv2\n\n")
    f.write("# Image data\n")
    f.write(f"image_data = {image.tolist() if 'image' in locals() else []}\n")

print(f"Script saved to: {output_file}")
