# Complete Setup Guide - Aeroleads Assignment

This guide will help you set up and run all three projects.

## Prerequisites

### Required Software
1. **Python 3.8+** - For LinkedIn scraper
2. **Ruby 3.2+** - For Rails apps
3. **PostgreSQL** - Database for Rails apps
4. **Chrome Browser** - For Selenium scraping
5. **Git** - Version control

### Installation Links
- Python: https://www.python.org/downloads/
- Ruby: https://www.ruby-lang.org/en/downloads/
- PostgreSQL: https://www.postgresql.org/download/
- Chrome: https://www.google.com/chrome/

## Quick Start

### 1. LinkedIn Scraper

```bash
cd linkedin-scraper

# Install dependencies
pip install -r requirements.txt

# Run scraper
python scraper.py
```

**Output**: `linkedin_profiles.csv` with 20 profiles

**Note**: LinkedIn may block scraping. The script includes anti-detection measures but may need a test account.

### 2. Autodialer App

```bash
cd autodialer

# Install Ruby dependencies
bundle install

# Setup database
rails db:create
rails db:migrate

# Configure Twilio (required)
cp .env.example .env
# Edit .env and add your Twilio credentials

# Start server
rails server -p 3000
```

**Visit**: http://localhost:3000

**Get Twilio Credentials**:
1. Sign up at https://www.twilio.com/try-twilio
2. Get free trial account ($15 credit)
3. Copy Account SID, Auth Token, and Phone Number
4. Add to `.env` file

### 3. Blog Generator App

```bash
cd blog-generator

# Install Ruby dependencies
bundle install

# Setup database
rails db:create
rails db:migrate

# Configure AI API (optional but recommended)
cp .env.example .env
# Edit .env and add your AI API key

# Start server
rails server -p 3001
```

**Visit**: http://localhost:3001

**Get AI API Keys** (choose one):
- **OpenAI**: https://platform.openai.com/ ($5 free credit)
- **Gemini**: https://makersuite.google.com/app/apikey (Free for Indians)
- **No API Key**: App works with template fallback

## Detailed Setup Instructions

### LinkedIn Scraper - Detailed

#### Option 1: Without Login (Limited Data)
```bash
python scraper.py
```

#### Option 2: With Login (More Data)
1. Edit `scraper.py`
2. Uncomment the login section (lines ~180-182)
3. Run: `python scraper.py`
4. Enter LinkedIn credentials when prompted

#### Troubleshooting
- **ChromeDriver not found**: Install via `pip install webdriver-manager`
- **LinkedIn blocks**: Use residential proxies or VPN
- **Login fails**: Use test account, not personal account

### Autodialer - Detailed

#### Twilio Setup
1. Create account at https://www.twilio.com/try-twilio
2. Verify your phone number
3. Get a Twilio phone number (free trial)
4. Copy credentials to `.env`:
```
TWILIO_ACCOUNT_SID=ACxxxxxxxxxxxxx
TWILIO_AUTH_TOKEN=your_auth_token
TWILIO_PHONE_NUMBER=+1234567890
```

#### Testing
⚠️ **IMPORTANT**: Only call 1800-xxx-xxxx toll-free numbers!

Example test numbers:
- 1-800-123-4567
- 1-800-555-1212
- 1-800-867-5309

#### Features to Test
1. **AI Command**: Type "call 18001234567"
2. **Bulk Upload**: Paste multiple numbers
3. **Call Logs**: View status of all calls

### Blog Generator - Detailed

#### AI API Setup

**Option 1: OpenAI (Recommended)**
```bash
# Get API key from https://platform.openai.com/
# Add to .env:
OPENAI_API_KEY=sk-xxxxxxxxxxxxx
```

**Option 2: Google Gemini (Free)**
```bash
# Get API key from https://makersuite.google.com/app/apikey
# Add to .env:
GEMINI_API_KEY=xxxxxxxxxxxxx
```

**Option 3: No API Key**
- App works without API keys
- Uses template-based generation
- Less natural but functional

#### Generating Articles

**Method 1: AI Prompt**
```
1. Understanding Ruby on Rails | Comprehensive guide for beginners
2. JavaScript Async/Await Patterns | Modern async programming
3. Docker Best Practices | Tips for containerization
```

**Method 2: Simple List**
```
Python Design Patterns
Machine Learning Basics
Kubernetes Tutorial
```

## Running All Projects Together

### Terminal 1: LinkedIn Scraper
```bash
cd linkedin-scraper
python scraper.py
```

### Terminal 2: Autodialer
```bash
cd autodialer
rails server -p 3000
```

### Terminal 3: Blog Generator
```bash
cd blog-generator
rails server -p 3001
```

## Testing Checklist

### LinkedIn Scraper
- [ ] Scrapes at least 10 profiles
- [ ] Generates CSV file
- [ ] CSV contains: name, headline, location
- [ ] No crashes or errors

### Autodialer
- [ ] Homepage loads at localhost:3000
- [ ] AI command works: "call 18001234567"
- [ ] Bulk upload accepts 10+ numbers
- [ ] Call logs display correctly
- [ ] Stats update after calls

### Blog Generator
- [ ] Homepage loads at localhost:3001
- [ ] Can generate articles from prompt
- [ ] Articles display at /blog
- [ ] Individual articles viewable
- [ ] At least 10 articles generated

## Creating the Video

### What to Show (6-7 minutes)

**Introduction (30 seconds)**
- Your name
- Assignment overview
- Tech stack used

**LinkedIn Scraper (1.5 minutes)**
- Show code structure
- Explain anti-detection measures
- Run the scraper
- Show CSV output

**Autodialer (2 minutes)**
- Show Rails app structure
- Explain Twilio integration
- Demo AI command interface
- Demo bulk upload
- Show call logs

**Blog Generator (2 minutes)**
- Show Rails app structure
- Explain AI API integration
- Generate articles with AI prompt
- Show generated articles at /blog
- Open individual article

**Conclusion (30 seconds)**
- Summary of features
- Challenges faced
- What you learned

### Recording Tips
- Use OBS Studio or Loom
- Show your face (optional but good)
- Speak clearly and explain your code
- Show running applications
- Highlight key features
- Keep it under 7 minutes

### Upload to YouTube
1. Go to https://studio.youtube.com/
2. Click "Create" → "Upload videos"
3. Upload your video
4. Set visibility to "Unlisted"
5. Copy the URL

## Deployment (Optional)

### Heroku (Free Tier)

**Autodialer**
```bash
cd autodialer
heroku create autodialer-yourname
heroku addons:create heroku-postgresql
heroku config:set TWILIO_ACCOUNT_SID=xxx
heroku config:set TWILIO_AUTH_TOKEN=xxx
heroku config:set TWILIO_PHONE_NUMBER=xxx
git push heroku main
heroku run rails db:migrate
```

**Blog Generator**
```bash
cd blog-generator
heroku create blog-generator-yourname
heroku addons:create heroku-postgresql
heroku config:set OPENAI_API_KEY=xxx
git push heroku main
heroku run rails db:migrate
```

### Other Free Hosting Options
- Railway: https://railway.app/
- Render: https://render.com/
- Fly.io: https://fly.io/

## Submission

### What to Submit
1. **GitHub Repository URL** (public)
2. **YouTube Video URL** (unlisted)
3. **Your Details**:
   - Current Salary
   - Expected Salary
   - Notice Period
   - Any other relevant info

### Send to
**WhatsApp**: 9981513777

### Message Format
```
Hi, I'm [Your Name]

Assignment Submission:
- GitHub: [your-repo-url]
- Video: [youtube-url]
- Current Salary: [amount]
- Expected Salary: [amount]
- Notice Period: [days]

Live Demos (if deployed):
- Autodialer: [heroku-url]
- Blog Generator: [heroku-url]

Thank you!
```

## Common Issues & Solutions

### Issue: Rails not installed
```bash
gem install rails
```

### Issue: PostgreSQL not running
```bash
# Windows
# Start PostgreSQL service from Services app

# Mac
brew services start postgresql

# Linux
sudo service postgresql start
```

### Issue: Bundle install fails
```bash
gem install bundler
bundle install
```

### Issue: Python dependencies fail
```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### Issue: ChromeDriver version mismatch
```bash
pip install --upgrade selenium webdriver-manager
```

## Tips for Success

1. **Use AI Tools**: Cursor, Copilot, Windsurf - they'll save you hours
2. **Test Everything**: Make sure all features work before recording
3. **Explain Your Code**: Show you understand, not just copy-paste
4. **Keep It Simple**: Focus on working features over perfection
5. **Document Issues**: If something doesn't work, explain why in README
6. **Be Honest**: If you couldn't complete something, mention it

## Time Estimate

- LinkedIn Scraper: 1 hour
- Autodialer: 1.5 hours
- Blog Generator: 1 hour
- Testing & Debugging: 30 minutes
- Video Recording: 30 minutes
- **Total**: 4-5 hours

## Questions?

If you face issues:
1. Check this guide
2. Read individual README files
3. Google the error message
4. Ask AI tools (ChatGPT, Claude)
5. Check Stack Overflow

Good luck! 🚀
