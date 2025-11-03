import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image
    sample_image = np.zeros((50, 50, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (10, 10), (40, 40), (0, 255, 0), 1)
    cv2.putText(sample_image, 'A', (20, 30), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.5, (255, 255, 255), 1)
    
    print("Created sample image in memory")
    
    # Save the image to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Write the image as a numpy array to the Python file
    with open(random_filename, 'w') as f:
        f.write("# This is a randomly named Python file containing image data\n")
        f.write("import numpy as np\n\n")
        f.write("# Image data as numpy array\n")
        f.write(f"image_data = np.array(\n{repr(sample_image.tolist())}\n, dtype=np.uint8)\n\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    print('Image data loaded successfully')\n")
        f.write("    print(f'Image shape: {image_data.shape}')\n")
        f.write("    print(f'First pixel (top-left): {image_data[0][0]}')\n")
        f.write("    print(f'Last pixel (bottom-right): {image_data[-1][-1]}')\n")
    
    print(f"Image data saved to randomly named file: {random_filename}")

if __name__ == '__main__':
    main()