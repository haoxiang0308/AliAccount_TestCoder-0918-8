#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API and save data.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def fetch_api_data(url):
    """Fetch data from the provided API URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_data_to_random_file(data):
    """Save the API data to a randomly named .py file."""
    random_filename = generate_random_filename()
    
    try:
        with open(random_filename, 'w') as file:
            # Write the API response data to the file
            file.write("# API Response Data\n")
            file.write("api_data = ")
            file.write(json.dumps(data, indent=2))
            file.write("\n")
        print(f"Data saved to {random_filename}")
        return random_filename
    except IOError as e:
        print(f"Error saving data to file: {e}")
        return None

def main():
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Fetching data from {api_url}...")
    api_data = fetch_api_data(api_url)
    
    if api_data:
        print("Data fetched successfully!")
        print(f"Sample data: {api_data.get('title', 'No title')[:50]}...")
        
        # Save the data to a randomly named .py file
        saved_filename = save_data_to_random_file(api_data)
        
        if saved_filename:
            print(f"API response saved to {saved_filename}")
        else:
            print("Failed to save data to file")
    else:
        print("Failed to fetch data from API")

if __name__ == "__main__":
    main()