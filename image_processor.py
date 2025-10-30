import cv2
import numpy as np
import os
import random
import string

def main():
    # Try to load an existing image or create a simple one if it doesn't exist
    image_path = "sample_image.jpg"
    
    # Check if image exists, if not create a simple colored image
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
        print(f"Loaded image from {image_path}")
    else:
        # Create a simple colored image (300x300 blue rectangle)
        image = 255 * np.ones((300, 300, 3), dtype=np.uint8)
        # Add some color variation to make it more interesting
        image[50:250, 50:250] = [255, 100, 50]  # Orange square
        image[100:200, 100:200] = [0, 255, 0]    # Green square in the middle
        print("Created a sample image since no image was found")
    
    if image is None:
        print(f"Could not load image from {image_path}")
        return
    
    # Skip displaying the image since there might not be a display available
    print("Skipping image display (no display available in this environment)")
    
    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved as {output_filename}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    main()