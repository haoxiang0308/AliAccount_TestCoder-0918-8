import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path=None):
    """
    Load an image, display it, and save this script with a random name.
    If no image is provided, create a simple test image.
    """
    # If no image path is provided, create a simple test image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or found. Creating a test image...")
        # Create a simple test image (300x300 with a colored rectangle)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
        cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Display the image
    cv2.imshow('Image', img)
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save this script with a random name
    random_filename = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # You can pass an image path as an argument, or it will create a test image
    import sys
    image_path = sys.argv[1] if len(sys.argv) > 1 else None
    load_display_save_image(image_path)