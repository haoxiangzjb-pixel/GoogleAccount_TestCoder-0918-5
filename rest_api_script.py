#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response."""
    # Using JSONPlaceholder API as an example public API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the content of this script
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response."""
    # Using JSONPlaceholder API as an example public API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def main():
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to get API response")

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

def main():
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to get API response")
    
    # Save this script to a randomly named file
    random_file = save_script_to_random_file()
    print(f"Also saved this script to a randomly named file: {random_file}")

if __name__ == "__main__":
    main()