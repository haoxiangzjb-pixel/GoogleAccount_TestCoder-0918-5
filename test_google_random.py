import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"test_google_{random_name}.py"

def create_selenium_test():
    """Create the Selenium test code as a string"""
    test_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

# Set up Chrome options (optional - for headless mode or other settings)
chrome_options = Options()
# chrome_options.add_argument("--headless")  # Uncomment to run in headless mode

# Initialize the Chrome driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to see the page load
    time.sleep(3)
    
    # Verify we're on the Google page by checking the title
    assert "Google" in driver.title
    print("Successfully opened Google!")
    
    # You can add more interactions here if needed
    
finally:
    # Close the browser
    driver.quit()
'''
    return test_code

# Generate a random filename
random_filename = generate_random_filename()

# Create the test code
selenium_test_code = create_selenium_test()

# Write the test code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_test_code.strip())

print(f"Selenium test saved to: {random_filename}")