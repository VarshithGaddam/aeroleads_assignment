#!/bin/bash

echo "=========================================="
echo "Aeroleads Assignment - Setup Script"
echo "=========================================="
echo ""

# Check prerequisites
echo "Checking prerequisites..."
echo ""

# Check Python
if command -v python3 &> /dev/null; then
    echo "✓ Python3 installed: $(python3 --version)"
else
    echo "✗ Python3 not found. Please install Python 3.8+"
    exit 1
fi

# Check Ruby
if command -v ruby &> /dev/null; then
    echo "✓ Ruby installed: $(ruby --version)"
else
    echo "✗ Ruby not found. Please install Ruby 3.2+"
    exit 1
fi

# Check PostgreSQL
if command -v psql &> /dev/null; then
    echo "✓ PostgreSQL installed: $(psql --version)"
else
    echo "✗ PostgreSQL not found. Please install PostgreSQL"
    exit 1
fi

echo ""
echo "=========================================="
echo "Setting up LinkedIn Scraper"
echo "=========================================="
cd linkedin-scraper
pip3 install -r requirements.txt
echo "✓ LinkedIn Scraper setup complete"
cd ..

echo ""
echo "=========================================="
echo "Setting up Autodialer"
echo "=========================================="
cd autodialer
bundle install
cp .env.example .env
echo "⚠ Please edit autodialer/.env with your Twilio credentials"
rails db:create
rails db:migrate
echo "✓ Autodialer setup complete"
cd ..

echo ""
echo "=========================================="
echo "Setting up Blog Generator"
echo "=========================================="
cd blog-generator
bundle install
cp .env.example .env
echo "⚠ Please edit blog-generator/.env with your AI API key"
rails db:create
rails db:migrate
echo "✓ Blog Generator setup complete"
cd ..

echo ""
echo "=========================================="
echo "Setup Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Add Twilio credentials to autodialer/.env"
echo "2. Add AI API key to blog-generator/.env"
echo ""
echo "To run the projects:"
echo "  LinkedIn Scraper: cd linkedin-scraper && python3 scraper.py"
echo "  Autodialer:       cd autodialer && rails server -p 3000"
echo "  Blog Generator:   cd blog-generator && rails server -p 3001"
echo ""
echo "See SETUP_GUIDE.md for detailed instructions"
echo ""
