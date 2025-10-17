import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def save_to_random_file(content):
    """
    Saves content to a randomly named .py file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    with open(random_name, 'w') as f:
        f.write(content)
    
    print(f"Content saved to {random_name}")
    return random_name

if __name__ == "__main__":
    api_data = call_rest_api()
    
    if api_data:
        # Create a Python script with the API data
        script_content = f'''# Generated Python script with API data
import json

api_response = {repr(api_data)}

def display_api_data():
    print("API Response Data:")
    print(json.dumps(api_response, indent=2))

if __name__ == "__main__":
    display_api_data()
'''
        random_filename = save_to_random_file(script_content)
        print(f"New script created: {random_filename}")