import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def process_image(image_path=None):
    """
    Load an image (or create a test image) and save this script with a random name.
    Skip display functionality in headless environments.
    """
    # If no image path provided, create a simple test image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or found. Creating a test image...")
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw a simple shape
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
        cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    print(f"Image shape: {img.shape}")
    print(f"Image dtype: {img.dtype}")
    
    # Instead of displaying, we'll just save the image to demonstrate processing
    output_path = "processed_image.jpg"
    cv2.imwrite(output_path, img)
    print(f"Processed image saved as: {output_path}")
    
    # Save this script with a random filename
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def process_image(image_path=None):
    """
    Load an image (or create a test image) and save this script with a random name.
    Skip display functionality in headless environments.
    """
    # If no image path provided, create a simple test image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or found. Creating a test image...")
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw a simple shape
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
        cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    print(f"Image shape: {img.shape}")
    print(f"Image dtype: {img.dtype}")
    
    # Instead of displaying, we'll just save the image to demonstrate processing
    output_path = "processed_image.jpg"
    cv2.imwrite(output_path, img)
    print(f"Processed image saved as: {output_path}")
    
    # Print a completion message
    print("Image processing completed!")

if __name__ == "__main__":
    # Example usage
    process_image()  # You can pass an image path as argument
'''
    
    # Generate random filename and save the script
    random_filename = generate_random_filename('.py')
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # Example usage
    process_image()  # You can pass an image path as argument