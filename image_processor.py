import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path):
    """
    Load an image, display it, and save it with a random name.
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {img.shape}")
    
    # Skip GUI display in headless environments
    import os
    if os.environ.get('DISPLAY'):
        # Display the image
        cv2.imshow('Loaded Image', img)
        
        # Wait for a key press
        print("Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Running in headless environment, skipping GUI display...")
        print("Image would be displayed in a GUI window if available.")
    
    # Generate a random filename
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    # Example usage - try to load an image if available
    # If no image is provided, we'll create a simple test image
    test_image_path = "test_image.jpg"
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        test_img = np.zeros((300, 300, 3), dtype=np.uint8)
        test_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(test_img, 'TEST', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 255), 3)
        cv2.imwrite(test_image_path, test_img)
        print(f"Created test image: {test_image_path}")
    
    load_display_save_image(test_image_path)