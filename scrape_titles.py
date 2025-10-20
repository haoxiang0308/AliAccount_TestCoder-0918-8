#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup.
This script scrapes page titles and saves them to a file.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse


def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(10))
    return f"scraped_titles_{random_part}{extension}"


def scrape_page_title(url):
    """Scrape the title from a given URL."""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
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


def scrape_multiple_pages(urls):
    """Scrape titles from multiple URLs."""
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        if title:
            titles[url] = title
    return titles


def save_titles_to_file(titles, filename):
    """Save scraped titles to a file."""
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n\n")
        for url, title in titles.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")


def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_multiple_pages(urls)
    
    if titles:
        # Generate a random filename for the output
        output_filename = generate_random_filename(".txt")
        save_titles_to_file(titles, output_filename)
        print(f"Titles saved to {output_filename}")
        
        print("\nScraped titles:")
        for url, title in titles.items():
            print(f"{url} -> {title}")
    else:
        print("No titles were scraped successfully.")


if __name__ == "__main__":
    main()