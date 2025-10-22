import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_save_image(image_path="test_image.jpg"):
    """
    Create a test image and save it to a file.
    """
    # Create a simple test image (300x300 with a colored rectangle)
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue background
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
    cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image
    cv2.imwrite(image_path, img)
    print(f"Image saved as: {image_path}")
    return img

def save_script_copy():
    """
    Save this script with a random name.
    """
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Create and save an image
    create_save_image()
    
    # Save this script with a random name
    save_script_copy()