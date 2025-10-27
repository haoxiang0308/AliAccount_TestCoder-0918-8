import requests
from bs4 import BeautifulSoup

def scrape_titles(urls):
    """
    Function to scrape page titles from a list of URLs
    """
    titles = []
    for url in urls:
        try:
            response = requests.get(url)
            response.raise_for_status()
            soup = BeautifulSoup(response.content, 'html.parser')
            
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = 'No title found'
                
            titles.append({'url': url, 'title': title})
        except Exception as e:
            titles.append({'url': url, 'title': f'Error: {str(e)}'})
    
    return titles

# Example usage
if __name__ == '__main__':
    urls = ['https://example.com', 'https://httpbin.org/html']
    results = scrape_titles(urls)
    for result in results:
        print(f'{result["url"]}: {result["title"]}')
