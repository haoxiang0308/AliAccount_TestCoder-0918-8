import requests
import random
import string

def generate_random_name(length=8):
    """Generate a random alphanumeric name."""
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))

def call_api(url):
    """
    Make a GET request to the specified API endpoint.
    
    Args:
        url (str): The API endpoint URL
        
    Returns:
        dict: JSON response from the API
    """
    try:
        # Generate a random user agent for the request
        headers = {
            'User-Agent': f'Mozilla/5.0 API Client/{generate_random_name(4)}'
        }
        
        # Make the GET request
        response = requests.get(url, headers=headers, timeout=10)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse and return JSON response
        return response.json()
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def main():
    # Example API endpoints - you can replace these with actual APIs
    api_urls = [
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://api.github.com/users/github",
        "https://api.coindesk.com/v1/bpi/currentprice.json"
    ]
    
    # Select a random API URL
    selected_url = random.choice(api_urls)
    print(f"Calling API: {selected_url}")
    
    # Call the API
    data = call_api(selected_url)
    
    if data:
        print("\nAPI Response:")
        print(data)

if __name__ == "__main__":
    main()
