import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the selenium test code"""
    test_code = '''from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(3)
    
    print("Successfully opened Google!")
    
    # You can add more interactions here if needed
    
finally:
    # Close the browser
    driver.quit()
'''
    return test_code

# Generate a random filename
random_filename = generate_random_filename()

# Create the selenium test code
test_code = create_selenium_test()

# Write the test code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(test_code)

print(f"Selenium test saved to: {random_filename}")

# Run the test
exec(test_code)