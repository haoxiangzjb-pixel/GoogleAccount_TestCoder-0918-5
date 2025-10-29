import requests
import json

def call_rest_api():
    """
    Makes a REST API call and prints the response
    """
    # Example API - you can change this to any API you want to call
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            # Print the response data
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            # You can also save the response to a file if needed
            with open("api_response.json", "w") as f:
                json.dump(data, f, indent=2)
            
            return data
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()