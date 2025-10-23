#!/usr/bin/env python3
"""
Randomly generated script containing API response data
Generated at: 2025-10-23 10:24:20.460597
"""

import json

# API Response Data
api_response = {
    "userId": 1,
    "id": 1,
    "title": "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
    "body": "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"
}

def display_api_data():
    """Function to display the stored API data"""
    print("Stored API Response:")
    print(json.dumps(api_response, indent=2))

if __name__ == "__main__":
    display_api_data()
