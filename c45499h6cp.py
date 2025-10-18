import requests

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
