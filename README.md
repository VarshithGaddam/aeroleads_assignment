# Aeroleads Assignment - Full Stack Developer

> **Assignment Submission for Aeroleads Full Stack Developer Position**
> 
> This repository contains three AI-powered projects built using Cursor, Copilot, and other AI coding tools.

## 🚀 Quick Links

- 📖 **[Complete Setup Guide](SETUP_GUIDE.md)** - Detailed installation instructions
- 🎥 **[Video Recording Guide](VIDEO_GUIDE.md)** - How to create your demo video
- 📝 **[Assignment Requirements](ASSIGNMENT.md)** - Original job description

## 📦 Projects Overview

### 1. 🔍 LinkedIn Profile Scraper (`linkedin-scraper/`)

**Python-based web scraper for LinkedIn profiles**

- ✅ Scrapes 20 LinkedIn profile URLs
- ✅ Saves data to CSV (name, headline, location, about, connections)
- ✅ Anti-detection measures (user agent rotation, random delays)
- ✅ Optional login support
- ✅ Selenium WebDriver with Chrome

**Tech Stack:** Python 3.x, Selenium, Chrome WebDriver

[View LinkedIn Scraper README →](linkedin-scraper/README.md)

---

### 2. 📞 Autodialer App (`autodialer/`)

**Ruby on Rails app for automated calling with AI interface**

- ✅ Bulk calling (upload 100+ phone numbers)
- ✅ AI command interface: "call 18001234567"
- ✅ Twilio API integration
- ✅ Real-time call logs and statistics
- ✅ Status tracking (completed, failed, busy, no-answer)
- ✅ Beautiful web interface

**Tech Stack:** Ruby on Rails 7.x, PostgreSQL, Twilio API, JavaScript

[View Autodialer README →](autodialer/README.md)

---

### 3. ✍️ AI Blog Generator (`blog-generator/`)

**Ruby on Rails app for AI-powered article generation**

- ✅ Generate 10+ articles with one prompt
- ✅ AI-powered content (OpenAI, Gemini, Perplexity)
- ✅ Natural language prompts
- ✅ Blog display at `/blog` route
- ✅ Template fallback (works without API keys)
- ✅ Beautiful article layout

**Tech Stack:** Ruby on Rails 7.x, PostgreSQL, OpenAI/Gemini API, JavaScript

[View Blog Generator README →](blog-generator/README.md)

---

## ⚡ Quick Start

### Prerequisites
- Python 3.8+
- Ruby 3.2+
- PostgreSQL
- Chrome Browser

### One-Command Setup (Linux/Mac)
```bash
chmod +x setup.sh
./setup.sh
```

### One-Command Setup (Windows)
```bash
setup.bat
```

### Manual Setup

**1. LinkedIn Scraper**
```bash
cd linkedin-scraper
pip install -r requirements.txt
python scraper.py
```

**2. Autodialer**
```bash
cd autodialer
bundle install
cp .env.example .env
# Edit .env with Twilio credentials
rails db:create db:migrate
rails server -p 3000
```
Visit: http://localhost:3000

**3. Blog Generator**
```bash
cd blog-generator
bundle install
cp .env.example .env
# Edit .env with AI API key
rails db:create db:migrate
rails server -p 3001
```
Visit: http://localhost:3001

---

## 🔑 API Keys Required

### Twilio (for Autodialer)
1. Sign up: https://www.twilio.com/try-twilio
2. Get free $15 credit
3. Copy Account SID, Auth Token, Phone Number
4. Add to `autodialer/.env`

### AI APIs (for Blog Generator)

**Option 1: OpenAI (Recommended)**
- Sign up: https://platform.openai.com/
- Free $5 credit for new accounts
- Add to `blog-generator/.env`

**Option 2: Google Gemini (Free for Indians)**
- Get key: https://makersuite.google.com/app/apikey
- Free tier: 60 requests/minute
- Add to `blog-generator/.env`

**Option 3: No API Key**
- App works with template fallback
- Less natural but functional

---

## 📊 Features Demonstrated

### LinkedIn Scraper
- [x] Web scraping with Selenium
- [x] Anti-detection techniques
- [x] Data extraction and CSV export
- [x] Error handling
- [x] Authentication support

### Autodialer
- [x] Ruby on Rails MVC architecture
- [x] Third-party API integration (Twilio)
- [x] AI command parsing
- [x] Real-time UI updates
- [x] Database operations (CRUD)
- [x] Bulk data processing

### Blog Generator
- [x] AI API integration (OpenAI/Gemini)
- [x] Natural language processing
- [x] Content generation
- [x] RESTful routing
- [x] Template rendering
- [x] Fallback mechanisms

---

## 🎥 Video Demonstration

**YouTube Video:** [Your Video Link Here - Unlisted]

**Video Contents (6-7 minutes):**
1. Introduction & Overview (30s)
2. LinkedIn Scraper Demo (1.5min)
3. Autodialer Demo (2min)
4. Blog Generator Demo (2min)
5. Conclusion (30s)

See [VIDEO_GUIDE.md](VIDEO_GUIDE.md) for recording instructions.

---

## 📁 Project Structure

```
aeroleads-assignment/
├── linkedin-scraper/          # Python Selenium scraper
│   ├── scraper.py            # Main scraper script
│   ├── requirements.txt      # Python dependencies
│   └── README.md
│
├── autodialer/               # Rails autodialer app
│   ├── app/
│   │   ├── controllers/      # Rails controllers
│   │   ├── models/           # ActiveRecord models
│   │   └── views/            # ERB templates
│   ├── config/               # Rails configuration
│   ├── db/                   # Database migrations
│   ├── Gemfile               # Ruby dependencies
│   └── README.md
│
├── blog-generator/           # Rails blog generator
│   ├── app/
│   │   ├── controllers/      # Rails controllers
│   │   ├── models/           # ActiveRecord models
│   │   └── views/            # ERB templates
│   ├── config/               # Rails configuration
│   ├── db/                   # Database migrations
│   ├── Gemfile               # Ruby dependencies
│   └── README.md
│
├── README.md                 # This file
├── SETUP_GUIDE.md           # Detailed setup instructions
├── VIDEO_GUIDE.md           # Video recording guide
├── setup.sh                 # Linux/Mac setup script
└── setup.bat                # Windows setup script
```

---

## 🧪 Testing

### LinkedIn Scraper
```bash
cd linkedin-scraper
python scraper.py
# Check linkedin_profiles.csv for output
```

### Autodialer
```bash
cd autodialer
rails server -p 3000
# Visit http://localhost:3000
# Test with 1800-xxx-xxxx numbers only!
```

### Blog Generator
```bash
cd blog-generator
rails server -p 3001
# Visit http://localhost:3001
# Generate articles with AI prompts
```

---

## 🚢 Deployment (Optional)

All apps can be deployed to free hosting:

- **Heroku** - https://heroku.com/
- **Railway** - https://railway.app/
- **Render** - https://render.com/
- **Fly.io** - https://fly.io/

See [SETUP_GUIDE.md](SETUP_GUIDE.md) for deployment instructions.

---

## 📝 Submission Checklist

- [ ] All three projects working
- [ ] GitHub repository is public
- [ ] README files complete
- [ ] Video recorded (6-7 minutes)
- [ ] Video uploaded to YouTube (Unlisted)
- [ ] Code is well-commented
- [ ] .env.example files included
- [ ] Sample data files included

---

## 📧 Submission

**Send to WhatsApp:** 9981513777

**Message Format:**
```
Hi, I'm [Your Name]

Aeroleads Assignment Submission:
- GitHub: [your-repo-url]
- Video: [youtube-url]
- Current Salary: [amount]
- Expected Salary: [amount]
- Notice Period: [days]

Live Demos (if deployed):
- Autodialer: [url]
- Blog Generator: [url]

Thank you!
```

---

## 🛠️ Built With

- **AI Tools:** Cursor, GitHub Copilot, Windsurf
- **Languages:** Python, Ruby, JavaScript
- **Frameworks:** Ruby on Rails 7.x
- **Database:** PostgreSQL
- **APIs:** Twilio, OpenAI, Google Gemini
- **Frontend:** HTML, CSS, JavaScript (Vanilla)
- **Tools:** Selenium, Chrome WebDriver

---

## 💡 What I Learned

- Web scraping with anti-detection techniques
- Twilio API integration for telephony
- AI API integration (OpenAI, Gemini)
- Ruby on Rails MVC architecture
- Real-time UI updates with JavaScript
- Database design and migrations
- Error handling and fallback mechanisms
- Using AI coding tools effectively

---

## 🐛 Known Issues & Solutions

### LinkedIn Scraper
- **Issue:** LinkedIn blocks scraping
- **Solution:** Use test account, proxies, or alternative data sources

### Autodialer
- **Issue:** Twilio trial limitations
- **Solution:** Use 1800-xxx-xxxx test numbers only

### Blog Generator
- **Issue:** AI API rate limits
- **Solution:** Template fallback works without API keys

---

## 📄 License

MIT License - Feel free to use this code for learning purposes.

---

## 🙏 Acknowledgments

- Aeroleads team for the interesting assignment
- AI coding tools (Cursor, Copilot) for productivity boost
- Open source community for amazing libraries

---

## 📞 Contact

**Candidate:** [Your Name]  
**Email:** [Your Email]  
**Phone:** [Your Phone]  
**LinkedIn:** [Your LinkedIn]  
**GitHub:** [Your GitHub]

**Current Salary:** [Amount]  
**Expected Salary:** [Amount]  
**Notice Period:** [Days]

---

Made with ❤️ using AI coding tools
