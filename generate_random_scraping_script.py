#!/usr/bin/env python3
"""
Script to generate a Python script using BeautifulSoup to scrape page titles.
The generated script will be saved with a random name.
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(10))
    return f"scrape_titles_{random_part}{extension}"


def create_scraping_script():
    """Create the content of the scraping script."""
    script_content = '''#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup


def scrape_page_title(url):
    """Scrape the title from a given URL."""
    try:
        headers = {
            \'User-Agent\': \'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36\'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, \'html.parser\')
        title_tag = soup.find(\'title\')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None


def main():
    # Example URL to scrape
    url = "https://example.com"
    
    print(f"Scraping title from: {url}")
    title = scrape_page_title(url)
    
    if title:
        print(f"Page title: {title}")
    else:
        print("Could not retrieve page title.")


if __name__ == "__main__":
    main()
'''
    return script_content


def main():
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Create the script content
    script_content = create_scraping_script()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"Scraping script created: {random_filename}")


if __name__ == "__main__":
    main()