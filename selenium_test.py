import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def run_selenium_test():
    """Open Google using Selenium and save test to a randomly named file"""
    # Set up Firefox options (optional - for headless mode)
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in headless mode for server environments
    
    # Initialize the Firefox driver with GeckoDriverManager
    service = Service(GeckoDriverManager().install())
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for page to load
        time.sleep(3)
        
        print(f"Successfully opened Google. Title: {driver.title}")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving test to: {random_filename}")
        
        # Create the test file with Selenium code
        test_code = '''import time
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.firefox.service import Service

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode for server environments

# Initialize the Firefox driver
service = Service(GeckoDriverManager().install())
driver = webdriver.Firefox(service=service, options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(3)
    
    print(f"Successfully opened Google. Title: {driver.title}")
    
finally:
    # Close the browser
    driver.quit()
'''
        
        # Write the test code to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(test_code)
        
        print(f"Selenium test saved to {random_filename}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()