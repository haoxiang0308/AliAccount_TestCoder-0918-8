import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def copy_file_with_random_name(source_file, extension=".py"):
    """Copy a file with a randomly generated name."""
    random_filename = generate_random_filename(extension)
    random_filepath = os.path.join("/workspace", random_filename)
    
    # Read the content from source file
    with open(source_file, 'r') as src:
        content = src.read()
    
    # Write content to the new file with random name
    with open(random_filepath, 'w') as dst:
        dst.write(content)
    
    print(f"File copied to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    source_file = "/workspace/api_script.py"
    copy_file_with_random_name(source_file)