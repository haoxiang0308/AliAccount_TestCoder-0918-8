#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script will fetch the title tags from web pages and save them to a file.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse

def generate_random_filename(extension=".txt"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def scrape_page_title(url):
    """Scrape the title from a given URL."""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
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

def scrape_titles_from_urls(urls):
    """Scrape titles from a list of URLs."""
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        if title:
            titles[url] = title
    return titles

def save_titles_to_file(titles, filename=None):
    """Save the scraped titles to a file."""
    if not filename:
        filename = generate_random_filename(".txt")
    
    with open(filename, 'w', encoding='utf-8') as f:
        for url, title in titles.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Titles saved to {filename}")
    return filename

def main():
    # Example URLs to scrape - you can modify this list
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_titles_from_urls(urls)
    
    if titles:
        filename = save_titles_to_file(titles)
        print(f"Scraping completed. Results saved to {filename}")
    else:
        print("No titles were scraped successfully.")

if __name__ == "__main__":
    main()