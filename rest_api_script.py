import requests
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def fetch_api_data():
    """Fetch data from a REST API"""
    # Using JSONPlaceholder API as an example
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_script_with_random_name():
    """Create and save a Python script with a random name"""
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Content of the script that will be saved
    script_content = '''import requests

def fetch_api_data():
    """Fetch data from a REST API"""
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {{e}}")
        return None

# Example usage
if __name__ == "__main__":
    print("Fetching data from REST API...")
    data = fetch_api_data()
    
    if data:
        print("Data retrieved successfully:")
        print(data)
    else:
        print("Failed to retrieve data")
'''
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Python script saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Fetch data from API
    print("Fetching data from REST API...")
    api_data = fetch_api_data()
    
    if api_data:
        print("Data retrieved successfully:")
        print(api_data)
        print()
    
    # Save the script with a random name
    save_script_with_random_name()