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
    Scrape the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if no protocol is specified
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
            
        response = requests.get(url, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
    
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        titles[url] = title
        print(f"Title: {title}\n")
    
    return titles

if __name__ == "__main__":
    # Example URLs to scrape
    urls_to_scrape = [
        "https://www.python.org",
        "https://www.github.com",
        "https://www.wikipedia.org"
    ]
    
    print("Starting web scraping for page titles...\n")
    
    titles = scrape_multiple_pages(urls_to_scrape)
    
    print("Scraping complete!")
    print("Results:")
    for url, title in titles.items():
        print(f"{url} -> {title}")