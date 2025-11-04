# AI Blog Generator

Ruby on Rails application that generates programming articles using AI APIs (ChatGPT, Gemini, Perplexity).

## Features

- 🤖 AI-powered article generation
- 📝 Bulk generation (10+ articles at once)
- 🎯 Natural language prompts
- 📚 Blog display at `/blog` route
- 🔄 Multiple AI service support (OpenAI, Gemini, Perplexity)
- 💾 PostgreSQL database storage

## Setup

### Prerequisites
- Ruby 3.2+
- PostgreSQL
- AI API Key (OpenAI, Gemini, or Perplexity)

### Installation

1. Install dependencies:
```bash
bundle install
```

2. Setup environment variables:
```bash
cp .env.example .env
# Add your AI API key to .env
```

3. Create database:
```bash
rails db:create
rails db:migrate
```

4. Start server:
```bash
rails server -p 3001
```

Visit: http://localhost:3001

## Getting AI API Keys

### OpenAI (ChatGPT) - Recommended
1. Sign up at https://platform.openai.com/
2. Go to API Keys section
3. Create new secret key
4. Free tier: $5 credit for new accounts

### Google Gemini - Free for Indians
1. Visit https://makersuite.google.com/app/apikey
2. Create API key
3. Free tier: 60 requests per minute

### Perplexity
1. Sign up at https://www.perplexity.ai/
2. Get API access
3. Free tier available

## Usage

### Method 1: AI Prompt Interface
Paste a list of titles with details:
```
1. Understanding Ruby on Rails | A comprehensive guide
2. JavaScript Async/Await Patterns
3. Docker Best Practices | Containerization tips
```

### Method 2: Simple List
One title per line:
```
Python Design Patterns
Machine Learning Basics
Kubernetes Tutorial
```

### Format Options
- `Title` - Simple title
- `Title | Details` - Title with additional context
- Numbered lists: `1. Title`
- Bullet points: `- Title`

## API Endpoints

- `GET /blog` - List all articles
- `GET /blog/:id` - Show article
- `POST /articles/ai_generate` - Generate from AI prompt
- `POST /articles/generate_bulk` - Generate from title list

## AI Service Priority

1. OpenAI (if `OPENAI_API_KEY` is set)
2. Gemini (if `GEMINI_API_KEY` is set)
3. Template fallback (if no API keys)

## Database Schema

### Articles Table
- title (string)
- content (text)
- author (string)
- views (integer)
- timestamps

## Customization

### Change AI Model
Edit `articles_controller.rb`:
```ruby
model: 'gpt-4' # or 'gpt-3.5-turbo'
```

### Adjust Content Length
```ruby
max_tokens: 3000 # Increase for longer articles
```

### Add Custom Prompts
Modify the `generate_article_content` method to customize the AI prompt.

## Deployment

Can be deployed to:
- Heroku
- Railway
- Render
- Fly.io

Example Heroku deployment:
```bash
heroku create
heroku addons:create heroku-postgresql
heroku config:set OPENAI_API_KEY=your_key
git push heroku main
heroku run rails db:migrate
```

## Sample Generated Articles

The app comes with a template fallback that generates structured articles even without AI API keys. With AI APIs, you get:

- More natural language
- Better code examples
- Industry-specific insights
- Current best practices

## License

MIT
