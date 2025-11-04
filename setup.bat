@echo off
echo ==========================================
echo Aeroleads Assignment - Setup Script
echo ==========================================
echo.

echo Checking prerequisites...
echo.

REM Check Python
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Python installed
) else (
    echo [ERROR] Python not found. Please install Python 3.8+
    exit /b 1
)

REM Check Ruby
ruby --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Ruby installed
) else (
    echo [ERROR] Ruby not found. Please install Ruby 3.2+
    exit /b 1
)

REM Check PostgreSQL
psql --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] PostgreSQL installed
) else (
    echo [ERROR] PostgreSQL not found. Please install PostgreSQL
    exit /b 1
)

echo.
echo ==========================================
echo Setting up LinkedIn Scraper
echo ==========================================
cd linkedin-scraper
pip install -r requirements.txt
echo [OK] LinkedIn Scraper setup complete
cd ..

echo.
echo ==========================================
echo Setting up Autodialer
echo ==========================================
cd autodialer
call bundle install
copy .env.example .env
echo [WARNING] Please edit autodialer\.env with your Twilio credentials
call rails db:create
call rails db:migrate
echo [OK] Autodialer setup complete
cd ..

echo.
echo ==========================================
echo Setting up Blog Generator
echo ==========================================
cd blog-generator
call bundle install
copy .env.example .env
echo [WARNING] Please edit blog-generator\.env with your AI API key
call rails db:create
call rails db:migrate
echo [OK] Blog Generator setup complete
cd ..

echo.
echo ==========================================
echo Setup Complete!
echo ==========================================
echo.
echo Next steps:
echo 1. Add Twilio credentials to autodialer\.env
echo 2. Add AI API key to blog-generator\.env
echo.
echo To run the projects:
echo   LinkedIn Scraper: cd linkedin-scraper ^&^& python scraper.py
echo   Autodialer:       cd autodialer ^&^& rails server -p 3000
echo   Blog Generator:   cd blog-generator ^&^& rails server -p 3001
echo.
echo See SETUP_GUIDE.md for detailed instructions
echo.
pause
