import unittest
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
