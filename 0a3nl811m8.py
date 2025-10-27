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
    
    print("Successfully opened Google")
    
    # Optional: You can perform additional actions here
    # For example, find the search box:
    # search_box = driver.find_element(By.NAME, "q")
    
finally:
    # Close the browser
    driver.quit()
