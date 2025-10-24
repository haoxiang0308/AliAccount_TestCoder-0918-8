import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a sample image for demonstration (since we don't know if a specific image exists)
    # This creates a colored rectangle with some text
    height, width = 400, 600
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Draw some shapes to make the image interesting
    cv2.rectangle(image, (50, 50), (250, 200), (0, 255, 0), -1)  # Green rectangle
    cv2.rectangle(image, (300, 100), (550, 300), (255, 0, 0), -1)  # Blue rectangle
    cv2.circle(image, (300, 200), 50, (0, 0, 255), -1)  # Red circle
    cv2.putText(image, 'OpenCV Image', (200, 350), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Since we're in a headless environment, we'll skip displaying the image
    print("Created an image in memory (skipping display in headless environment)")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script (this same script) to the randomly named file
    script_content = '''import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a sample image for demonstration (since we don't know if a specific image exists)
    # This creates a colored rectangle with some text
    height, width = 400, 600
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Draw some shapes to make the image interesting
    cv2.rectangle(image, (50, 50), (250, 200), (0, 255, 0), -1)  # Green rectangle
    cv2.rectangle(image, (300, 100), (550, 300), (255, 0, 0), -1)  # Blue rectangle
    cv2.circle(image, (300, 200), 50, (0, 0, 255), -1)  # Red circle
    cv2.putText(image, 'OpenCV Image', (200, 350), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Since we're in a headless environment, we'll skip displaying the image
    print("Created an image in memory (skipping display in headless environment)")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    print(f"Random filename generated: {random_filename}")
    
    # You can save the image itself if needed
    # cv2.imwrite('sample_image.jpg', image)

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()