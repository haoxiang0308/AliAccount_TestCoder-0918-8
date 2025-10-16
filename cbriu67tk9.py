#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API.
This script fetches data from a public API and prints the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Call a REST API and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the content of this script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

def main():
    # Example API call (using JSONPlaceholder as an example)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    print(f"Calling API: {api_url}")
    
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    
    # Save this script to a randomly named file
    random_file = save_script_to_random_file()
    print(f"Current script also saved to: {random_file}")

if __name__ == "__main__":
    main()