@echo off
echo Setting up Autodialer...
echo.

echo Creating database...
bundle exec rake db:create
bundle exec rake db:migrate

echo.
echo Setup complete!
echo.
echo To start the server, run:
echo   bundle exec rails server -p 3000
echo.
pause
