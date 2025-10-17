#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string

def scrape_page_titles(url):
    """
    Scrapes page titles from the given URL
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find all title tags
        titles = soup.find_all('title')
        
        # Also find h1, h2, h3 tags as they often contain important titles
        headings = soup.find_all(['h1', 'h2', 'h3'])
        
        return titles, headings
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

def main():
    # Example URL to scrape - you can change this to any URL
    url = input("Enter the URL to scrape titles from (or press Enter for example.com): ").strip()
    
    if not url:
        url = "https://example.com"
    
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    print(f"Scraping titles from: {url}")
    
    titles, headings = scrape_page_titles(url)
    
    if titles is not None and headings is not None:
        print("\n--- Page Title(s) ---")
        if titles:
            for i, title in enumerate(titles, 1):
                print(f"{i}. {title.get_text().strip()}")
        else:
            print("No title tags found.")
        
        print("\n--- Headings (H1, H2, H3) ---")
        if headings:
            for i, heading in enumerate(headings, 1):
                tag_name = heading.name.upper()
                text = heading.get_text().strip()
                print(f"{i}. [{tag_name}] {text}")
        else:
            print("No headings found.")
    else:
        print("Failed to scrape the webpage.")

if __name__ == "__main__":
    main()