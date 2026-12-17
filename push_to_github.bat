@echo off
REM ==== First push to GitHub ====
REM Double-click to push to the default repo, or pass another URL as argument 1.
cd /d "%~dp0"

set "REPO_URL=https://github.com/AmeedShaik/subseawatch-dashboard.git"
if not "%~1"=="" set "REPO_URL=%~1"

where git >nul 2>nul || (echo Git not found. Install from https://git-scm.com & pause & exit /b 1)

REM One-time identity (only sets it if missing)
git config --global user.name  >nul 2>nul || git config --global user.name  "Ameed Hussain Shaik"
git config --global user.email >nul 2>nul || git config --global user.email "ameedhussain.shaik@technipfmc.com"

if not exist .git git init
git add .
git commit -m "Initial SUBSEAWATCH setup" || echo (Nothing new to commit)
git branch -M main
git remote remove origin 2>nul
git remote add origin "%REPO_URL%"

echo.
echo Pushing to %REPO_URL% ...
git push -u origin main
if errorlevel 1 (
  echo.
  echo Push failed. Check: repo exists on GitHub, it is EMPTY ^(no README^), and you signed in.
)
pause