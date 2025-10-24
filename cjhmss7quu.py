import requests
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
