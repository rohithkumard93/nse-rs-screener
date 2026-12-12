@echo off
echo ====================================================
echo   NSE RS Screener - Starting Backend
echo ====================================================
echo.
cd /d "%~dp0"
set PYTHONPATH=%~dp0
echo Starting Flask API server on http://localhost:5000
echo Press Ctrl+C to stop.
echo.
python app.py
pause