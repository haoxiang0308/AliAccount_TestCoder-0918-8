import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def create_opencv_script_with_random_name():
    """Create a Python script using OpenCV with a random name."""
    # Sample OpenCV code to include in the random Python file
    opencv_code = '''import cv2
import numpy as np

# Load an image
img = cv2.imread('sample_image.jpg')

if img is not None:
    print(f"Image loaded with shape: {img.shape}")
    
    # Display the image (if in GUI environment)
    import os
    if os.environ.get('DISPLAY'):
        cv2.imshow('Sample Image', img)
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Running in headless mode, skipping display")
    
    # Save a copy of the image
    cv2.imwrite('copy_sample_image.jpg', img)
    print("Image processed successfully!")
else:
    print("Could not load image")
'''
    
    # Generate a random Python filename
    random_filename = generate_random_filename('.py')
    
    # Write the OpenCV code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(opencv_code)
    
    print(f"Created OpenCV Python script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_opencv_script_with_random_name()