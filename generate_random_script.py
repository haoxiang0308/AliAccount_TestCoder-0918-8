import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_api_script_to_random_file():
    """Save the REST API script to a randomly named .py file"""
    
    # The content of our REST API script
    api_script_content = '''import requests
import random
import string

def call_rest_api():
    """
    Makes a REST API call using the requests library and prints the response.
    """
    # Example API - you can replace this with any REST API endpoint
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Print the response data
        print("API Response Status Code:", response.status_code)
        print("API Response Data:")
        print(response.json())
        
        return response.json()
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(api_script_content)
    
    print(f"REST API script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_api_script_to_random_file()