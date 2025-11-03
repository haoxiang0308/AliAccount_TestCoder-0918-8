import cv2
import numpy as np

# Load and display an image
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 50]  # Fill with orange color
cv2.putText(img, 'Sample Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

try:
    cv2.imshow('Image Display', img)
    print('Displaying image. Press any key in the image window to continue...')
    cv2.waitKey(0)
    cv2.destroyAllWindows()
except:
    print('Could not display image (likely running in headless environment)')
