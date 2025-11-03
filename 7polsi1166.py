#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    titles = {}
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            print(f"Scraping: {url}")
            
            # Send GET request
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
                titles[url] = title
                print(f"Title found: {title}")
            else:
                titles[url] = "No title found"
                print("No title found")
                
        except requests.exceptions.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles[url] = f"Error: {e}"
        
        except Exception as e:
            print(f"Unexpected error when processing {url}: {e}")
            titles[url] = f"Error: {e}"
        
        # Be respectful and add a small delay
        time.sleep(1)
    
    return titles

def main():
    """Main function to demonstrate the web scraper"""
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',       # Simple example page
        'https://httpbin.org/json'   # Test page with JSON
    ]
    
    # You can also accept URLs from command line arguments
    if len(sys.argv) > 1:
        urls = sys.argv[1:]
    
    print(f"Scraping titles from {len(urls)} URLs...\n")
    
    titles = scrape_page_titles(urls)
    
    print("\n" + "=" * 40)
    print("Results:")
    print("=" * 40)
    
    for url, title in titles.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 40)

if __name__ == "__main__":
    main()