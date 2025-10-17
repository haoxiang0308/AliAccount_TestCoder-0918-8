import cv2
import numpy as np

# Load an image
img = cv2.imread('sample_image.jpg')

if img is not None:
    print(f"Image loaded with shape: {img.shape}")
    
    # Display the image (if in GUI environment)
    import os
    if os.environ.get('DISPLAY'):
        cv2.imshow('Sample Image', img)
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Running in headless mode, skipping display")
    
    # Save a copy of the image
    cv2.imwrite('copy_sample_image.jpg', img)
    print("Image processed successfully!")
else:
    print("Could not load image")
