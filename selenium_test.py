import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def create_selenium_test():
    # Create the Selenium test code
    selenium_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
import time

def test_open_google():
    # Initialize the Chrome driver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for page to load
        time.sleep(2)
        
        # Verify that the page title contains 'Google'
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"/workspace/{random_name}.py"
    
    # Write the code to the randomly named file
    with open(filename, 'w') as f:
        f.write(selenium_code)
    
    print(f"Selenium test saved to {filename}")
    return filename

# Run the function to create the test
if __name__ == "__main__":
    created_file = create_selenium_test()
    print(f"Created Selenium test file: {created_file}")