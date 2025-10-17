#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        # Add protocol if missing
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
        
        response = requests.get(url, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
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

def generate_random_filename():
    """
    Generate a random Python filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Example URLs to scrape
    urls = [
        "https://example.com",
        "https://python.org",
        "https://github.com"
    ]
    
    print("Scraping page titles...")
    titles = {}
    
    for url in urls:
        title = scrape_page_title(url)
        if title:
            titles[url] = title
            print(f"{url}: {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the results to a file
    with open(random_filename, 'w') as f:
        f.write("# Scraped page titles\n\n")
        f.write("titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    for url, title in titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"\nResults saved to {random_filename}")

if __name__ == "__main__":
    main()