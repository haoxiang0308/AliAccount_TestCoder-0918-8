import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    # Example API: JSONPlaceholder (a fake online REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(json.dumps(response.json(), indent=2))
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

def save_to_random_file(content):
    """
    Saves content to a randomly named .py file
    """
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        # Convert the API response to a string representation for saving
        content_to_save = f"# API Response Data\napi_response = {repr(api_data)}\n\nprint('API Response loaded successfully!')\nprint(api_response)\n"
        
        # Save to a randomly named .py file
        random_file = save_to_random_file(content_to_save)
        print(f"Data saved to: {random_file}")