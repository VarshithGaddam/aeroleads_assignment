@echo off
echo ==========================================
echo Checking Installation
echo ==========================================
echo.

echo Checking Python...
python --version
if %errorlevel% neq 0 (
    echo [ERROR] Python not installed
) else (
    echo [OK] Python installed
)
echo.

echo Checking Ruby...
ruby --version
if %errorlevel% neq 0 (
    echo [ERROR] Ruby not installed
) else (
    echo [OK] Ruby installed
)
echo.

echo Checking Rails...
rails --version
if %errorlevel% neq 0 (
    echo [ERROR] Rails not installed - Run: gem install rails
) else (
    echo [OK] Rails installed
)
echo.

echo Checking PostgreSQL...
psql --version
if %errorlevel% neq 0 (
    echo [ERROR] PostgreSQL not installed
) else (
    echo [OK] PostgreSQL installed
)
echo.

echo Checking Git...
git --version
if %errorlevel% neq 0 (
    echo [ERROR] Git not installed
) else (
    echo [OK] Git installed
)
echo.

echo ==========================================
echo Installation Check Complete
echo ==========================================
pause
