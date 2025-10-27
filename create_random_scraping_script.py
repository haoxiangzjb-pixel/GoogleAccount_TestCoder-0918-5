#!/usr/bin/env python3
"""
Script to create a randomly named Python file with BeautifulSoup scraping functionality
"""
import random
import string
import os

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_scraping_script(filename):
    """
    Create a Python script with BeautifulSoup scraping functionality
    """
    script_content = '''#!/usr/bin/env python3
"""
Randomly generated script to scrape page titles from URLs using BeautifulSoup
"""
import requests
from bs4 import BeautifulSoup

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.RequestException as e:
        return f"Error fetching URL: {{e}}"
    except Exception as e:
        return f"Error parsing page: {{e}}"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test site with HTML
        "https://example.com",
        "https://httpbin.org/json"   # This might not have a title
    ]
    
    print("Scraping page titles...")
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)

if __name__ == "__main__":
    main()
'''
    
    with open(filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created scraping script: {filename}")

def main():
    random_filename = generate_random_filename()
    create_scraping_script(random_filename)
    print(f"Successfully created {random_filename} with BeautifulSoup scraping functionality")

if __name__ == "__main__":
    main()