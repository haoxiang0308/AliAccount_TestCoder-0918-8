#!/usr/bin/env python3
"""
Web Page Title Scraper
This script scrapes titles from web pages using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urljoin, urlparse

def generate_random_filename():
    """Generate a random filename with .txt extension"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"scraped_titles_{random_string}.txt"

def scrape_page_title(url):
    """Scrape the title from a single web page"""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None

def scrape_multiple_pages(urls):
    """Scrape titles from multiple web pages"""
    titles = []
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        if title:
            titles.append((url, title))
    return titles

def save_titles_to_file(titles, filename):
    """Save scraped titles to a file"""
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("="*50 + "\n")
        for url, title in titles:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-"*50 + "\n")
    print(f"Titles saved to {filename}")

def main():
    # Example URLs to scrape (you can modify this list)
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_multiple_pages(urls)
    
    if titles:
        output_filename = generate_random_filename()
        save_titles_to_file(titles, output_filename)
        
        print("\nScraped titles:")
        for url, title in titles:
            print(f"- {url}: {title}")
    else:
        print("No titles were scraped successfully.")

if __name__ == "__main__":
    main()