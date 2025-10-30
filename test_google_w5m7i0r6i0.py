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