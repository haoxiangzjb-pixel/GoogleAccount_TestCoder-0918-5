import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# The Selenium test code
selenium_test_code = '''from selenium import webdriver
import time

def selenium_test():
    # Initialize the Chrome driver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page
        time.sleep(3)
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()
'''

# Generate a random filename
random_filename = generate_random_filename()

# Write the Selenium test code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_test_code)

print(f"Selenium test saved to: {random_filename}")