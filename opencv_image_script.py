import cv2
import numpy as np
import os
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV and save the script to a randomly named .py file
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Generate a random filename for the .py script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Save this script to the randomly named file
    script_content = '''import cv2
import numpy as np

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Press any key in the image window to close it...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the image window

if __name__ == "__main__":
    # Example usage - you can change this path to your image
    image_path = "example.jpg"  # Replace with your image path
    load_and_display_image(image_path)
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Example usage - you can change this path to your image
    image_path = "example.jpg"  # Replace with your image path
    print("This script will load and display an image, then save itself with a random name.")
    print("Note: Make sure to replace 'example.jpg' with the path to your actual image.")
    # Run the function to load and display image and save to random name
    load_and_display_image(image_path)