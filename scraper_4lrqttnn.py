#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a list of URLs and saves them to a file.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
import random
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add a delay to be respectful to the server
        time.sleep(random.uniform(0.5, 1.5))
        
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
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
    Scrape titles from multiple webpages.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        print(f"Title: {title}\n")
    
    return results


def save_results_to_csv(results, filename="scraped_titles.csv"):
    """
    Save scraped results to a CSV file.
    
    Args:
        results (list): List of tuples containing (url, title)
        filename (str): Name of the output CSV file
    """
    with open(filename, mode='w', newline='', encoding='utf-8') as file:
        writer = csv.writer(file)
        writer.writerow(['URL', 'Title'])  # Header row
        writer.writerows(results)
    
    print(f"Results saved to {filename}")


def main():
    # Example URLs to scrape - replace with your target URLs
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt",  # This will likely not have a title
    ]
    
    print("Starting to scrape page titles...\n")
    
    # Scrape the pages
    results = scrape_multiple_pages(urls_to_scrape)
    
    # Save results to CSV
    save_results_to_csv(results)
    
    print("Scraping completed!")


if __name__ == "__main__":
    main()