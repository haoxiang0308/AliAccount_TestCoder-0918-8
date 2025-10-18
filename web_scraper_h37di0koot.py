#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs using BeautifulSoup.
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
        # Add headers to make the request look more like a real browser
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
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

def main():
    """
    Main function to demonstrate the scraper
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page that always returns HTML
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title, good for testing
    ]
    
    print("Scraping page titles...")
    titles = {}
    
    for url in urls:
        title = scrape_page_title(url)
        if title:
            titles[url] = title
            print(f"{url}: {title}")

    print("\nScraped titles:")
    for url, title in titles.items():
        print(f"{url} -> {title}")

if __name__ == "__main__":
    main()
