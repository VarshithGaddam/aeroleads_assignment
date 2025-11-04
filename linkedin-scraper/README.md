# LinkedIn Profile Scraper

Scrapes LinkedIn profile data and saves to CSV format.

## Features
- Scrapes 20 LinkedIn profiles
- Anti-detection measures (user agent rotation, delays)
- Option to login or scrape without authentication
- Exports data to CSV

## Setup

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Download ChromeDriver (or use webdriver-manager):
```bash
# ChromeDriver will be auto-downloaded by webdriver-manager
```

## Usage

```bash
python scraper.py
```

To use with login (uncomment in code):
- Edit `scraper.py` and uncomment the login section
- Enter your LinkedIn credentials when prompted

## Output

Creates `linkedin_profiles.csv` with columns:
- profile_url
- name
- headline
- location
- about
- connections

## Notes

- Uses random delays (3-6 seconds) between requests
- LinkedIn may block scraping - use test account
- Consider using proxies for production use
- Respects robots.txt and rate limiting
