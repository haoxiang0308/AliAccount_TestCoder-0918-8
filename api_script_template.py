import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def fetch_and_save_api_data():
    """Fetch data from a REST API and save it to a randomly named .py file"""
    # Example API - you can replace this with any REST API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Get the data from the API
        api_data = response.json()
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Create content for the .py file
        file_content = f'''# API Response Data
# Retrieved from: {api_url}

api_response = {json.dumps(api_data, indent=2)}

if __name__ == "__main__":
    print("API Response:")
    print(api_response)
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(file_content)
        
        print(f"API data saved to {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"Error: {e}")
        return None

if __name__ == "__main__":
    fetch_and_save_api_data()