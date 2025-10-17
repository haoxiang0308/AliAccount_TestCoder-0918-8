import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_and_save_test_image():
    """Create a simple test image and save it."""
    # Create a simple test image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    # Draw some shapes to make it interesting
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
    cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
    cv2.putText(img, 'Test Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the test image
    test_image_name = generate_random_filename(".png")
    cv2.imwrite(test_image_name, img)
    print(f"Test image saved as: {test_image_name}")
    return img

def save_random_named_script():
    """Save this script with a random name."""
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_and_save_test_image():
    """Create a simple test image and save it."""
    # Create a simple test image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    # Draw some shapes to make it interesting
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
    cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
    cv2.putText(img, 'Test Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the test image
    test_image_name = generate_random_filename(".png")
    cv2.imwrite(test_image_name, img)
    print(f"Test image saved as: {test_image_name}")
    return img

def save_random_named_script():
    """Save this script with a random name."""
    # This would contain the same content as the original script
    pass

if __name__ == "__main__":
    print("Creating test image...")
    img = create_and_save_test_image()
    print("Image created and saved.")
'''
    
    # Generate a random filename and save the script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    print("Creating test image...")
    img = create_and_save_test_image()
    print("Saving script with random name...")
    save_random_named_script()
    print("Process completed successfully!")