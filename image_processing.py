import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path):
    """
    Load an image, display it (if possible), and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Try to display the image if GUI is available
    try:
        # Check if we can access a display
        import os
        display = os.environ.get('DISPLAY')
        if display:
            # Display the image
            cv2.imshow('Loaded Image', img)
            print("Press any key to close the image window and continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the image window
        else:
            print("No display available, skipping image display...")
            print("Image loaded successfully but not displayed (no GUI available)")
    except cv2.error:
        print("Could not display image (GUI not available), but continuing with save...")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Error: Could not save the image")

# Example usage
if __name__ == "__main__":
    # For demonstration purposes, we'll create a sample image first
    # since we don't know if a specific image exists in the workspace
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue background
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the sample image temporarily
    temp_filename = "temp_sample_image.jpg"
    cv2.imwrite(temp_filename, sample_img)
    
    # Now process the sample image
    load_display_save_image(temp_filename)
    
    # Clean up the temporary image file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)