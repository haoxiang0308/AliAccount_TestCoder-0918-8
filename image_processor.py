import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Load an image from file
    image_path = 'test_image.jpg'
    
    # Check if the image file exists
    if not os.path.exists(image_path):
        print(f"Error: Image file '{image_path}' not found!")
        return
    
    # Load the image using OpenCV
    image = cv2.imread(image_path)
    
    # Check if the image was loaded successfully
    if image is None:
        print(f"Error: Could not load image from '{image_path}'")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display information about the image instead of showing it (since we're in a headless environment)
    print(f"Image loaded with dimensions: {image.shape[1]}x{image.shape[0]}, channels: {image.shape[2]}")
    print("Image display skipped (running in headless environment)")
    
    # Generate a random filename
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print(f"Failed to save image as: {random_filename}")

if __name__ == "__main__":
    main()