import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    try:
        # Using JSONPlaceholder API as an example
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make a GET request
        response = requests.get(url)
        
        # Check if request was successful
        response.raise_for_status()
        
        # Parse JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()