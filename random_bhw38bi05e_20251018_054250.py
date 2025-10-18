import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension"""
    # Create a random string of 10 characters
    random_str = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"random_{random_str}_{timestamp}{extension}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it if possible, and save this script with a random name
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Successfully loaded image with shape: {image.shape}")
    
    # In a headless environment, we'll skip the GUI display
    # Check for DISPLAY environment variable to determine if GUI is available
    import os
    if os.getenv('DISPLAY'):
        try:
            # Display the image
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key to close the window...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close all OpenCV windows
        except cv2.error as e:
            print(f"Could not display image: {e}")
    else:
        print("Running in headless environment, skipping image display")
    
    # Show the image info
    print(f"Image shape: {image.shape}")
    print(f"Image dtype: {image.dtype}")
    print(f"Image min pixel value: {image.min()}")
    print(f"Image max pixel value: {image.max()}")
    
    # Read the content of this script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random filename: {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    # Example usage - you can replace this with your image path
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        # Create a sample image if no image is provided
        sample_img = np.random.randint(0, 255, (300, 300, 3), dtype=np.uint8)
        cv2.imwrite('sample_image.jpg', sample_img)
        image_path = 'sample_image.jpg'
        print(f"Created sample image: {image_path}")
    
    load_and_display_image(image_path)