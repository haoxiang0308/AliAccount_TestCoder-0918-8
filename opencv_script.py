import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def save_script_copy():
    """Save a copy of this script with a random .py filename."""
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    random_script_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_script_name}")
    return random_script_name

def main():
    # Load an image (using a placeholder path - you can change this to any image path)
    # If no image exists at the path, we'll create a simple test image
    image_path = "test_image.jpg"  # Change this to your actual image path
    
    # Try to load the image
    img = cv2.imread(image_path)
    
    # If image doesn't exist, create a sample image
    if img is None:
        print(f"Image at {image_path} not found. Creating a sample image...")
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw something simple on the image
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image only if running in an environment with GUI support
    # In headless environments, skip display and just save the image
    import os
    if os.getenv('DISPLAY'):
        try:
            cv2.imshow('Image', img)
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
        except cv2.error:
            print("Could not display image (GUI not available). Image shape:", img.shape)
    else:
        print("Running in headless environment, skipping image display.")
        print("Image shape:", img.shape)
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename(".jpg")
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")
    
    # Save a copy of this script with a random .py filename
    save_script_copy()

if __name__ == "__main__":
    main()