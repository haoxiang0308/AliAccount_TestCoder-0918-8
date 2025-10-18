import os
import random
import string
import shutil

def generate_random_filename(extension=".proto"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

# Generate a random filename
random_filename = generate_random_filename()

# Source file
source_file = "profile_service.proto"

# Destination file with random name
destination_file = random_filename

# Copy the file with the random name
shutil.copy(source_file, destination_file)

print(f"Proto file saved as: {destination_file}")