import os
import random
import string

# Read the content of the API script
with open('/workspace/api_script.py', 'r') as f:
    script_content = f.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filepath = os.path.join('/workspace', random_filename)

# Write the content to the new random filename
with open(random_filepath, 'w') as f:
    f.write(script_content)

print(f"API script saved to randomly named file: {random_filepath}")