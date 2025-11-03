import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image if no image is available
    # In a real scenario, you would load an existing image
    sample_image = np.zeros((100, 100, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (20, 20), (80, 80), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Hi', (40, 55), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Created sample image in memory")
    
    # Save the image to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Write the image as a numpy array to the Python file
    with open(random_filename, 'w') as f:
        f.write("# This is a randomly named Python file containing image data\n")
        f.write("import numpy as np\nimport cv2\n\n")
        f.write("# Image data as numpy array\n")
        f.write(f"image_data = np.array(\n{repr(sample_image.tolist())}\n, dtype=np.uint8)\n\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    print('Image data loaded successfully')\n")
        f.write("    print(f'Image shape: {image_data.shape}')\n")
        f.write("    cv2.imshow('Loaded Image', image_data)\n")
        f.write("    print('Displaying image. Press any key to continue...')\n")
        f.write("    cv2.waitKey(0)\n")
        f.write("    cv2.destroyAllWindows()\n")
    
    print(f"Image data saved to randomly named file: {random_filename}")

if __name__ == '__main__':
    main()