import requests
import json
import random
import string

def fetch_api_data(url):
    """
    Fetch data from a REST API and return the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_to_random_file(data, prefix="api_output_"):
    """
    Save the API response to a randomly named .py file
    """
    # Generate a random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"{prefix}{random_suffix}.py"
    
    # Write the API response to the file
    with open(filename, 'w') as f:
        f.write("# API Response Data\n")
        f.write("api_response = ")
        f.write(json.dumps(data, indent=2))
        f.write("\n")
    
    print(f"API response saved to {filename}")
    return filename

def main():
    # Example API call - using JSONPlaceholder API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Fetching data from {api_url}...")
    api_data = fetch_api_data(api_url)
    
    if api_data:
        print("Data fetched successfully!")
        print("Saving to random .py file...")
        save_to_random_file(api_data)
    else:
        print("Failed to fetch data from API")

if __name__ == "__main__":
    main()