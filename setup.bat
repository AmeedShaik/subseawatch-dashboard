@echo off
REM ==== SUBSEAWATCH one-time setup (Windows) ====
cd /d "%~dp0"
where py >nul 2>nul || (echo Python launcher "py" not found. Install Python 3.10+ from python.org & pause & exit /b 1)
if not exist .venv py -m venv .venv
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
echo.
set /p STEALTH=Install Scrapling stealth browser (needed for primary newsrooms)? [y/N]:
if /i "%STEALTH%"=="y" (
  python -m pip install "scrapling[fetchers]"
  scrapling install
)
echo.
echo Running offline self-test...
python test_pipeline.py
echo.
echo Setup complete. Use run_dashboard.bat to scrape and open the dashboard.
pause
