import unittest
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
import random
import string


class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        """Set up the test environment with headless Chrome"""
        options = Options()
        options.add_argument("--headless")  # Run in headless mode
        options.add_argument("--no-sandbox")  # Bypass OS security model
        options.add_argument("--disable-dev-shm-usage")  # Overcome limited resource problems
        options.add_argument("--disable-gpu")  # Applicable to Windows OS only
        options.add_argument("--remote-debugging-port=9222")  # This is important for headless mode
        
        service = Service(ChromeDriverManager().install())
        self.driver = webdriver.Chrome(service=service, options=options)
        self.driver.implicitly_wait(10)

    def test_open_google(self):
        """Test that opens Google homepage"""
        driver = self.driver
        driver.get("https://www.google.com")
        
        # Verify we're on the Google homepage
        self.assertIn("Google", driver.title)
        print(f"Successfully opened Google. Page title: {driver.title}")

    def tearDown(self):
        """Clean up after the test"""
        self.driver.quit()


def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def save_test_to_random_file():
    """Save this test to a randomly named .py file"""
    # Get the current script content
    script_content = '''import unittest
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager


class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        """Set up the test environment with headless Chrome"""
        options = Options()
        options.add_argument("--headless")
        options.add_argument("--no-sandbox")
        options.add_argument("--disable-dev-shm-usage")
        options.add_argument("--disable-gpu")
        options.add_argument("--remote-debugging-port=9222")
        
        service = Service(ChromeDriverManager().install())
        self.driver = webdriver.Chrome(service=service, options=options)
        self.driver.implicitly_wait(10)

    def test_open_google(self):
        """Test that opens Google homepage"""
        driver = self.driver
        driver.get("https://www.google.com")
        
        # Verify we're on the Google homepage
        self.assertIn("Google", driver.title)
        print(f"Successfully opened Google. Page title: {driver.title}")

    def tearDown(self):
        """Clean up after the test"""
        self.driver.quit()


if __name__ == "__main__":
    unittest.main()
'''
    
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Headless test saved to: {random_filename}")
    return random_filename


if __name__ == "__main__":
    # Save the test to a randomly named file
    random_file = save_test_to_random_file()
    
    # Run the test
    unittest.main(argv=['first-arg-is-ignored'], exit=False, verbosity=2)