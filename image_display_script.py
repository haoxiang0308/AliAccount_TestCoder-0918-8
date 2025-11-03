import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def main():
    # Try to load a sample image - you can replace this with your own image path
    # For demonstration, let's create a simple image if no image exists
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some text to make the image more interesting
    cv2.putText(img, 'Sample Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Try to display the image (may fail in headless environments)
    try:
        cv2.imshow('Image Display', img)
        print("Displaying image. Press any key in the image window to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        display_success = True
    except cv2.error as e:
        print(f"Could not display image (likely running in headless environment): {e}")
        display_success = False
    
    # Save the image to a randomly named .py file (this is the requirement)
    random_filename = generate_random_filename(".py")
    print(f"Saving script to randomly named file: {random_filename}")
    
    # Create the script content that would load and display an image
    script_content = '''import cv2
import numpy as np

# Load and display an image
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 50]  # Fill with orange color
cv2.putText(img, 'Sample Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

try:
    cv2.imshow('Image Display', img)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
except cv2.error as e:
    print(f"Could not display image (likely running in headless environment): {e}")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")
    
    if not display_success:
        print("Note: Image display was skipped due to headless environment, but the random .py file was created successfully.")

if __name__ == "__main__":
    main()