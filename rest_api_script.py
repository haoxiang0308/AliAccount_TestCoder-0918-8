#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder API which is a free testing API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("Successfully fetched data from the API")
            print("Status Code:", response.status_code)
            
            # Parse the JSON response
            data = response.json()
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            return data
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
        return None

def save_to_random_file(content):
    """
    Function to save content to a randomly named .py file
    """
    # Generate a random filename with 10 random characters
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"random_script_{random_chars}.py"
    
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Content saved to {filename}")
    return filename

if __name__ == "__main__":
    print("Calling REST API...")
    api_data = call_rest_api()
    
    if api_data:
        # Create a simple script with the fetched data
        script_content = f'''#!/usr/bin/env python3
\"\"\"
Randomly generated script containing API response data
Generated at: {__import__('datetime').datetime.now()}
\"\"\"

import json

# API Response Data
api_response = {json.dumps(api_data, indent=4)}

def display_api_data():
    \"\"\"Function to display the stored API data\"\"\"
    print("Stored API Response:")
    print(json.dumps(api_response, indent=2))

if __name__ == "__main__":
    display_api_data()
'''
        
        # Save the script to a randomly named file
        random_filename = save_to_random_file(script_content)
        print(f"Random script created: {random_filename}")
    else:
        print("Failed to fetch data from the API")