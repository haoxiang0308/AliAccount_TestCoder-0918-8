#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
import os

def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the page: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension.
    
    Args:
        extension (str): The file extension (default: ".py")
    
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def main():
    """
    Main function to demonstrate the scraper and save to a random filename.
    """
    print("Page Title Scraper using BeautifulSoup")
    print("-" * 40)
    
    # Use a default URL to avoid user input
    url = "https://example.com"
    
    print(f"Scraping title from: {url}")
    title = scrape_page_title(url)
    print(f"Page title: {title}")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    print(f"\nGenerating random filename: {random_filename}")
    
    # Read the content of the current script
    current_script_content = """#!/usr/bin/env python3
\"\"\"
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
\"\"\"

import requests
from bs4 import BeautifulSoup
import random
import string
import os

def scrape_page_title(url):
    \"\"\"
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the page or an error message
    \"\"\"
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return \"No title found\"
            
    except requests.RequestException as e:
        return f\"Error fetching the page: {e}\"
    except Exception as e:
        return f\"An error occurred: {e}\"

def generate_random_filename(extension=\".py\"):
    \"\"\"
    Generate a random filename with the given extension.
    
    Args:
        extension (str): The file extension (default: \".py\")
    
    Returns:
        str: A random filename
    \"\"\"
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f\"{random_name}{extension}\"

def main():
    \"\"\"
    Main function to demonstrate the scraper and save to a random filename.
    \"\"\"
    print(\"Page Title Scraper using BeautifulSoup\")
    print(\"-\" * 40)
    
    # Use a default URL to avoid user input
    url = \"https://example.com\"
    
    print(f\"Scraping title from: {url}\")
    title = scrape_page_title(url)
    print(f\"Page title: {title}\")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    print(f\"\\nGenerating random filename: {random_filename}\")
    
    # Read the content of the current script
    current_script_content = # This would be the actual content of this script
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(current_script_content)
    
    print(f\"Script saved successfully to {random_filename}\")

if __name__ == \"__main__\":
    main()
"""

    # Write the content to the randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(current_script_content)
    
    print(f"Script saved successfully to {random_filename}")
    
    # Verify the file was created
    if os.path.exists(random_filename):
        print(f"File {random_filename} confirmed to exist.")
    else:
        print(f"Error: File {random_filename} was not created.")

if __name__ == "__main__":
    main()