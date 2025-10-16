import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file(source_file, destination_dir="."):
    """Read a source script file and save it with a random name"""
    # Read the source file
    with open(source_file, 'r') as f:
        content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    destination_path = os.path.join(destination_dir, random_filename)
    
    # Write the content to the new file
    with open(destination_path, 'w') as f:
        f.write(content)
    
    print(f"Script saved to: {destination_path}")
    return destination_path

if __name__ == "__main__":
    # Save the API script to a randomly named file
    saved_file = save_script_to_random_file("api_script.py")
    print(f"Successfully saved the API script to {saved_file}")