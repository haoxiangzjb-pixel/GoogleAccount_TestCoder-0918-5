from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create the Selenium test code
def create_selenium_test():
    test_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(3)
    
    print("Successfully opened Google.com")
    
    # You can add more interactions here if needed
    
finally:
    # Close the browser
    driver.quit()
'''
    return test_code

# Generate random filename
random_filename = generate_random_filename()

# Write the test to the random filename
with open(random_filename, 'w') as f:
    f.write(create_selenium_test())

print(f"Selenium test saved to: {random_filename}")