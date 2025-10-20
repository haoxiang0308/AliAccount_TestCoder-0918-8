import cv2
import numpy as np

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Press any key in the image window to close it...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the image window

if __name__ == "__main__":
    # Example usage - you can change this path to your image
    image_path = "example.jpg"  # Replace with your image path
    load_and_display_image(image_path)
