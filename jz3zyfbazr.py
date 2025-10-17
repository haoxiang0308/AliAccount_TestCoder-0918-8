# Scraped page titles

titles = {
    'https://example.com': 'Example Domain',
    'https://python.org': 'Welcome to Python.org',
    'https://github.com': 'GitHub · Build and ship software on a single, collaborative platform · GitHub',
}

if __name__ == '__main__':
    for url, title in titles.items():
        print(f'{url}: {title}')
