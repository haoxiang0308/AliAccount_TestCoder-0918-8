#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def fetch_api_data(url):
    """Fetch data from the specified API URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_script_to_random_file():
    """Create a script that calls a REST API and save it to a randomly named .py file."""
    # Example API to use
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Fetch data from the API
    data = fetch_api_data(api_url)
    
    if data is None:
        print("Failed to fetch data from API. Exiting.")
        return
    
    # Create the content for the new script
    script_content = f'''#!/usr/bin/env python3
\"\"\"
Python script that calls a REST API and processes the response.
This script was randomly generated with filename.
\"\"\"

import requests
import json

def main():
    print("Fetching data from REST API...")
    
    # API endpoint
    url = "{api_url}"
    
    try:
        response = requests.get(url)
        response.raise_for_status()
        
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Save response to file
        with open("api_response.json", "w") as f:
            json.dump(data, f, indent=2)
        
        print("\\nResponse saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error: {{e}}")
    except Exception as e:
        print(f"Unexpected error: {{e}}")

if __name__ == "__main__":
    main()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script successfully saved to {random_filename}")

if __name__ == "__main__":
    save_script_to_random_file()