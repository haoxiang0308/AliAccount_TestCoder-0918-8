import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def process_image():
    # Create a sample image if no image is provided
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (60, 280), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Print a message instead of trying to display the image since there's no GUI in this environment
    print("Image created successfully. Skipping display since no GUI is available in this environment.")
    
    # Save the image to a file for reference
    cv2.imwrite('sample_image.jpg', sample_image)
    print("Sample image saved as 'sample_image.jpg'")
    
    # Save the image to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Write a simple Python script that loads and displays this image
    script_content = f'''import cv2
import numpy as np

# This script was randomly generated

def load_and_display_image():
    # Create the same sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (60, 280), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Image loaded successfully. Display skipped in headless environment.")

if __name__ == "__main__":
    load_and_display_image()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Image processing complete. Created random script file: {random_filename}")

if __name__ == "__main__":
    process_image()