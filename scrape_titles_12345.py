#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        title = scrape_page_title(url)
        results[url] = title
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    return results


if __name__ == "__main__":
    # Example usage
    if len(sys.argv) > 1:
        # If command line arguments provided, use those URLs
        urls = sys.argv[1:]
    else:
        # Default example URLs
        urls = [
            "https://httpbin.org/html",
            "https://example.com",
            "https://httpbin.org/robots.txt"  # This one likely won't have a title
        ]
    
    print("Scraping page titles...")
    print("=" * 50)
    
    titles = scrape_multiple_pages(urls)
    
    # Optionally save results to a file
    with open("scraped_titles.txt", "w", encoding="utf-8") as f:
        for url, title in titles.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print("\nResults saved to scraped_titles.txt")