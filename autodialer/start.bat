@echo off
echo Starting Autodialer on port 3000...
echo.
echo Open your browser to: http://localhost:3000
echo.
echo Press Ctrl+C to stop the server
echo.
bundle exec puma -p 3000
