import cv2
import numpy as np
import os

# Load an image from the system (you can replace 'path_to_image' with an actual path if needed)
# For demonstration, let's create a simple image using numpy
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 0, 0]  # Blue color



# Save the script with a random name
import random
import string

random_filename = "script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Get the current script's content (this file itself) and save it under the new name
with open(__file__, 'r') as f:
    script_content = f.read()

with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_filename}")
