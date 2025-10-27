#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrapes the title from a given URL
    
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
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def generate_random_filename(extension=".py"):
    """
    Generates a random filename with the given extension
    
    Args:
        extension (str): The file extension to use
    
    Returns:
        str: A random filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Example usage
    url = input("Enter the URL to scrape the title from: ").strip()
    
    if not url:
        print("No URL provided, using example.com")
        url = "https://example.com"
    
    # Ensure the URL has a scheme
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    title = scrape_page_title(url)
    print(f"Page title: {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename(".txt")
    print(f"Saving result to: {random_filename}")
    
    # Save the result to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(f"URL: {url}\n")
        f.write(f"Title: {title}\n")
    
    print("Done!")

if __name__ == "__main__":
    main()