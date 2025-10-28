import requests
import json
import random
import string

def make_api_call():
    """
    Makes a REST API call to JSONPlaceholder and saves the response
    """
    try:
        # Make a GET request to a REST API (using JSONPlaceholder as an example)
        response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:", response.json())
            
            # Save response to a file with random name
            random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'
            with open(random_name, 'w') as f:
                json.dump(response.json(), f, indent=2)
            print(f"Response saved to {random_name}")
            
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred during the API call: {e}")
        return None

if __name__ == "__main__":
    result = make_api_call()