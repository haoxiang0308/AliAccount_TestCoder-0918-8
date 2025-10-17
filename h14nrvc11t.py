#!/usr/bin/env python3
"""
Python script that calls a REST API and processes the response.
This script was randomly generated with filename.
"""

import requests
import json

def main():
    print("Fetching data from REST API...")
    
    # API endpoint
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()
        
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Save response to file
        with open("api_response.json", "w") as f:
            json.dump(data, f, indent=2)
        
        print("\nResponse saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error: {e}")
    except Exception as e:
        print(f"Unexpected error: {e}")

if __name__ == "__main__":
    main()
