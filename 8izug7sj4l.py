import cv2
import numpy as np

# This script was randomly generated

def load_and_display_image():
    # Create the same sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (60, 280), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Image loaded successfully. Display skipped in headless environment.")

if __name__ == "__main__":
    load_and_display_image()
