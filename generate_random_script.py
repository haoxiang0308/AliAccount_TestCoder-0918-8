import os
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Read the content from the original script
with open('/workspace/mysql_select_script.py', 'r') as source_file:
    content = source_file.read()

# Generate a random filename
random_filename = generate_random_filename()
random_filepath = os.path.join('/workspace', random_filename)

# Write the content to the new file with the random name
with open(random_filepath, 'w') as dest_file:
    dest_file.write(content)

print(f"Script saved to: {random_filepath}")