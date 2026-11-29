@echo off
setlocal
cd /d "%~dp0"
title Qurba iOS v1.2.8 - Push to GitHub Actions
echo ============================================================
echo   Qurba iOS v1.2.8 - Auto Upload to GitHub (Builds .IPA)
echo ============================================================
echo.
where git >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Git is not installed. Install Git from https://git-scm.com
  pause
  exit /b 1
)
set /p REPO_URL=Paste your empty GitHub repo URL (e.g. https://github.com/user/qurba-ios.git): 
if "%REPO_URL%"=="" (
  echo [ERROR] No URL entered.
  pause
  exit /b 1
)
if exist ".git" rmdir /s /q ".git"
git init
git branch -M main
git add -A
git commit -m "Qurba iOS v1.2.8"
git remote add origin "%REPO_URL%"
git push -u origin main --force
if errorlevel 1 (
  echo.
  echo [ERROR] Push failed. Make sure you are signed into GitHub.
  pause
  exit /b 1
)
echo.
echo ============================================================
echo   UPLOADED! Open your GitHub repo -> Actions tab.
echo   Xcode on macOS is building Qurba-iOS-1.2.8.ipa right now!
echo ============================================================
pause
