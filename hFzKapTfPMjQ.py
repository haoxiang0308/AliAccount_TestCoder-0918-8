import cv2
import numpy as np
import random
import string
import os

def main():
    # Create a sample image for demonstration
    # In a real scenario, you would load an existing image file using cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 255, 255]  # White background

    # Draw some shapes to make the image interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.circle(sample_image, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
    cv2.putText(sample_image, 'OpenCV Demo', (70, 270), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)

    # Save the image to a file with a random name
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    cv2.imwrite(output_filename, sample_image)
    print(f"Image saved as {output_filename}")

    # Also save the Python script itself with a random name
    script_random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    script_filename = f"{script_random_name}.py"

    # Get the current script content and save it to a new file
    with open(__file__, 'r') as f:
        script_content = f.read()

    with open(script_filename, 'w') as f:
        f.write(script_content)

    print(f"Python script saved as {script_filename}")
    
    # List all .py files in the current directory to verify
    py_files = [f for f in os.listdir('.') if f.endswith('.py') and f != 'opencv_script_final.py']
    print(f"Other Python files in directory: {py_files}")

if __name__ == "__main__":
    main()