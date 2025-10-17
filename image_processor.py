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
    
    If no image is provided, it will create a simple test image.
    """
    # If no image path provided, create a simple test image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or image not found. Creating a test image...")
        # Create a simple test image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw some shapes to make it interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
        cv2.putText(img, 'Test Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image from file
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Display the image
    cv2.imshow('Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Save this script with a random name
    script_content = '''import cv2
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
    
    If no image is provided, it will create a simple test image.
    """
    # If no image path provided, create a simple test image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or image not found. Creating a test image...")
        # Create a simple test image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw some shapes to make it interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
        cv2.putText(img, 'Test Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image from file
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Display the image
    cv2.imshow('Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Save this script with a random name
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(__doc__)
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can specify an image path or leave as None for test image
    load_display_save_image()  # Pass an image path as argument if you have one
'''
    
    # Generate a random filename and save the script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can specify an image path or leave as None for test image
    load_display_save_image()  # Pass an image path as argument if you have one