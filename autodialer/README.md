# Autodialer - AI-Powered Call System

Ruby on Rails application for automated calling using Twilio API with AI command interface.

## Features

- 📞 Bulk calling (upload 100+ phone numbers)
- 🤖 AI command interface ("call 18001234567")
- 📊 Real-time call logs and statistics
- ✅ Status tracking (completed, failed, busy, no-answer)
- 🎙️ AI voice integration ready

## Setup

### Prerequisites
- Ruby 3.2+
- PostgreSQL
- Twilio Account (free trial available)

### Installation

1. Install dependencies:
```bash
bundle install
```

2. Setup environment variables:
```bash
cp .env.example .env
# Edit .env with your Twilio credentials
```

3. Create database:
```bash
rails db:create
rails db:migrate
```

4. Start server:
```bash
rails server
```

Visit: http://localhost:3000

## Twilio Setup

1. Sign up at https://www.twilio.com/try-twilio
2. Get your Account SID and Auth Token from Console
3. Get a Twilio phone number
4. Add credentials to `.env` file

## Usage

### AI Command Interface
Type natural language commands:
- "call 18001234567"
- "dial 18009876543"

### Bulk Upload
Paste phone numbers (one per line or comma-separated):
```
18001234567
18009876543
18005551234
```

### Testing
⚠️ **IMPORTANT**: Only use 1800-xxx-xxxx toll-free numbers for testing!

## API Endpoints

- `POST /calls` - Bulk create calls
- `POST /calls/ai_command` - AI command execution
- `GET /calls/logs` - Get call logs

## Adding AI Voice

To add AI voice to calls, modify the Twilio call creation in `calls_controller.rb`:

```ruby
client.calls.create(
  from: ENV['TWILIO_PHONE_NUMBER'],
  to: phone_number,
  twiml: '<Response><Say voice="Polly.Joanna">Hello from AI!</Say></Response>'
)
```

Or integrate with services like:
- ElevenLabs
- Play.ht
- Google Cloud Text-to-Speech

## Database Schema

### Calls Table
- phone_number (string)
- status (string): queued, completed, failed, busy, no-answer
- twilio_sid (string)
- error_message (text)
- called_at (datetime)
- timestamps

## Deployment

Can be deployed to:
- Heroku (free tier)
- Railway
- Render
- Fly.io

## License

MIT
