import random
import string
import os

# OpenCV script content
opencv_script = '''import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def load_display_save_image(image_path):
    """
    Loads an image, displays it, and saves it with a random filename.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Press any key to close the image window...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved as {output_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python script.py <image_path>")
        sys.exit(1)
    
    image_path = sys.argv[1]
    load_display_save_image(image_path)
'''

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the OpenCV script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(opencv_script)

print(f"OpenCV script saved to: {random_filename}")