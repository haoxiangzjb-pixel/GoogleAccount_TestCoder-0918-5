#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time
import random

def scrape_page_titles(url):
    """
    Scrape page titles from a given URL
    
    Args:
        url (str): The URL to scrape titles from
    
    Returns:
        list: List of page titles found
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        print(f"Fetching content from: {url}")
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the main title (usually in <title> tag)
        title_tag = soup.find('title')
        main_title = title_tag.get_text().strip() if title_tag else "No title found"
        
        # Find all heading tags (h1, h2, h3, etc.)
        headings = []
        for i in range(1, 7):  # h1 through h6
            heading_tags = soup.find_all(f'h{i}')
            for tag in heading_tags:
                headings.append({
                    'level': i,
                    'text': tag.get_text().strip()
                })
        
        return {
            'main_title': main_title,
            'headings': headings
        }
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def main():
    """
    Main function to demonstrate the web scraping functionality
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Default URL to scrape if none provided
    default_url = "https://httpbin.org/html"  # A test page with HTML content
    
    # You can change this to any URL you want to scrape
    url = input(f"Enter URL to scrape (or press Enter for default '{default_url}'): ").strip()
    
    if not url:
        url = default_url
    
    result = scrape_page_titles(url)
    
    if result:
        print(f"\nMain Page Title: {result['main_title']}")
        print(f"\nHeadings found on the page:")
        
        if result['headings']:
            for heading in result['headings']:
                print(f"  H{heading['level']}: {heading['text']}")
        else:
            print("  No headings found on the page.")
    else:
        print("Failed to scrape the page.")

if __name__ == "__main__":
    main()