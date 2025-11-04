import csv
import time
import random
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.chrome.options import Options
from selenium.common.exceptions import TimeoutException, NoSuchElementException

class LinkedInScraper:
    def __init__(self):
        self.setup_driver()
        self.profiles_data = []
        
    def setup_driver(self):
        """Setup Chrome driver with anti-detection measures"""
        chrome_options = Options()
        chrome_options.add_argument('--disable-blink-features=AutomationControlled')
        chrome_options.add_argument('--user-agent=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36')
        chrome_options.add_experimental_option("excludeSwitches", ["enable-automation"])
        chrome_options.add_experimental_option('useAutomationExtension', False)
        
        self.driver = webdriver.Chrome(options=chrome_options)
        self.driver.execute_script("Object.defineProperty(navigator, 'webdriver', {get: () => undefined})")
        
    def login_linkedin(self, email, password):
        """Login to LinkedIn"""
        try:
            self.driver.get('https://www.linkedin.com/login')
            time.sleep(2)
            
            email_field = self.driver.find_element(By.ID, 'username')
            password_field = self.driver.find_element(By.ID, 'password')
            
            email_field.send_keys(email)
            time.sleep(1)
            password_field.send_keys(password)
            time.sleep(1)
            
            login_button = self.driver.find_element(By.CSS_SELECTOR, 'button[type="submit"]')
            login_button.click()
            
            time.sleep(5)
            print("✓ Logged in successfully")
            return True
        except Exception as e:
            print(f"✗ Login failed: {str(e)}")
            return False
    
    def scrape_via_google(self, profile_url):
        """Try to access LinkedIn profile via Google search"""
        try:
            search_query = f"site:linkedin.com/in {profile_url.split('/')[-1]}"
            google_url = f"https://www.google.com/search?q={search_query}"
            
            self.driver.get(google_url)
            time.sleep(random.uniform(2, 4))
            
            # Click first result
            first_result = self.driver.find_element(By.CSS_SELECTOR, 'div.g a')
            first_result.click()
            time.sleep(3)
            
            return True
        except Exception as e:
            print(f"Google search method failed: {str(e)}")
            return False
    
    def extract_profile_data(self, profile_url):
        """Extract data from LinkedIn profile"""
        try:
            self.driver.get(profile_url)
            time.sleep(random.uniform(3, 5))
            
            data = {
                'profile_url': profile_url,
                'name': '',
                'headline': '',
                'location': '',
                'about': '',
                'connections': ''
            }
            
            # Extract name
            try:
                name = self.driver.find_element(By.CSS_SELECTOR, 'h1.text-heading-xlarge').text
                data['name'] = name
            except:
                pass
            
            # Extract headline
            try:
                headline = self.driver.find_element(By.CSS_SELECTOR, 'div.text-body-medium').text
                data['headline'] = headline
            except:
                pass
            
            # Extract location
            try:
                location = self.driver.find_element(By.CSS_SELECTOR, 'span.text-body-small.inline').text
                data['location'] = location
            except:
                pass
            
            # Extract about
            try:
                about = self.driver.find_element(By.CSS_SELECTOR, 'div.display-flex.ph5.pv3 span[aria-hidden="true"]').text
                data['about'] = about[:200]  # First 200 chars
            except:
                pass
            
            # Extract connections
            try:
                connections = self.driver.find_element(By.CSS_SELECTOR, 'span.t-bold').text
                data['connections'] = connections
            except:
                pass
            
            print(f"✓ Scraped: {data['name'] or 'Unknown'}")
            return data
            
        except Exception as e:
            print(f"✗ Failed to scrape {profile_url}: {str(e)}")
            return None
    
    def scrape_profiles(self, profile_urls, use_login=False, email='', password=''):
        """Scrape multiple LinkedIn profiles"""
        if use_login:
            if not self.login_linkedin(email, password):
                print("Continuing without login...")
        
        for i, url in enumerate(profile_urls, 1):
            print(f"\n[{i}/{len(profile_urls)}] Processing: {url}")
            
            data = self.extract_profile_data(url)
            if data:
                self.profiles_data.append(data)
            
            # Random delay to avoid detection
            time.sleep(random.uniform(3, 6))
        
        return self.profiles_data
    
    def save_to_csv(self, filename='linkedin_profiles.csv'):
        """Save scraped data to CSV"""
        if not self.profiles_data:
            print("No data to save")
            return
        
        keys = self.profiles_data[0].keys()
        
        with open(filename, 'w', newline='', encoding='utf-8') as f:
            writer = csv.DictWriter(f, fieldnames=keys)
            writer.writeheader()
            writer.writerows(self.profiles_data)
        
        print(f"\n✓ Data saved to {filename}")
        print(f"Total profiles scraped: {len(self.profiles_data)}")
    
    def close(self):
        """Close the browser"""
        self.driver.quit()


def main():
    # Sample LinkedIn profile URLs
    profile_urls = [
        'https://www.linkedin.com/in/satyanadella/',
        'https://www.linkedin.com/in/sundarpichai/',
        'https://www.linkedin.com/in/jeffweiner08/',
        'https://www.linkedin.com/in/williamhgates/',
        'https://www.linkedin.com/in/reidhoffman/',
        'https://www.linkedin.com/in/sherylsandberg/',
        'https://www.linkedin.com/in/timcook/',
        'https://www.linkedin.com/in/marissameyer/',
        'https://www.linkedin.com/in/ericschmidt/',
        'https://www.linkedin.com/in/22varshith-gaddam-4842622a2/',
        'https://www.linkedin.com/in/arianaahuffington/',
        'https://www.linkedin.com/in/melindagates/',
        'https://www.linkedin.com/in/jack-dorsey/',
        'https://www.linkedin.com/in/evanwilliams/',
        'https://www.linkedin.com/in/benioff/',
        'https://www.linkedin.com/in/danielek/',
        'https://www.linkedin.com/in/adambain/',
        'https://www.linkedin.com/in/dickc/',
        'https://www.linkedin.com/in/travisk/',
        'https://www.linkedin.com/in/brianchesky/'
    ]
    
    print("=" * 60)
    print("LinkedIn Profile Scraper")
    print("=" * 60)
    
    scraper = LinkedInScraper()
    
    try:
        # Option 1: Scrape without login (may have limited data)
        print("\nStarting scraping process...")
        scraper.scrape_profiles(profile_urls, use_login=False)
        
        # Option 2: Uncomment to use login
        # email = input("Enter LinkedIn email: ")
        # password = input("Enter LinkedIn password: ")
        # scraper.scrape_profiles(profile_urls, use_login=True, email=email, password=password)
        
        scraper.save_to_csv('linkedin_profiles.csv')
        
    except KeyboardInterrupt:
        print("\n\nScraping interrupted by user")
    except Exception as e:
        print(f"\n\nError: {str(e)}")
    finally:
        scraper.close()
        print("\nBrowser closed")


if __name__ == '__main__':
    main()
