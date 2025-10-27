from selenium import webdriver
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
