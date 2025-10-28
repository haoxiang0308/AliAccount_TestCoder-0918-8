import requests
import json

def fetch_data_from_api():
    """Fetches data from a REST API and displays the results"""
    try:
        # Making a GET request to a public API
        response = requests.get('https://jsonplaceholder.typicode.com/users')
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print(f'Successfully fetched {len(data)} users from the API')
        print('First user:', data[0]['name'])
        
        # Return the data
        return data
        
    except requests.exceptions.RequestException as e:
        print(f'Error making API request: {e}')
        return None

if __name__ == '__main__':
    result = fetch_data_from_api()
    if result:
        print('API call completed successfully!')
