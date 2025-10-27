import random
import string
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.firefox.service import Service
import time

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def selenium_test():
    print("Creating Selenium test with Firefox (will fail without Firefox installed, but will still create the random file)")
    
    # Generate a random filename
    random_filename = create_random_filename()
    
    # Create the Selenium test content
    test_content = '''from selenium import webdriver
from selenium.webdriver.firefox.options import Options
import time

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")

# Initialize the driver
driver = webdriver.Firefox(options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to ensure page loads
    time.sleep(2)
    
    # Verify we're on the Google page
    assert "Google" in driver.title
    
    print("Successfully opened Google!")
    print(f"Title: {driver.title}")
    
finally:
    # Close the browser
    driver.quit()
'''
    
    # Write the test content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_content)
    
    print(f"Selenium test saved to: {random_filename}")
    print("Note: This file will fail to run without Firefox and geckodriver installed")

if __name__ == "__main__":
    selenium_test()