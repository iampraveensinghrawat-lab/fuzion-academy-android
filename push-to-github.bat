@echo off
title Push Fuzion Academy Android App to GitHub
echo =======================================================
echo   Fuzion Academy - Standalone Android App GitHub Setup
echo =======================================================
echo.

set /p REPO_URL="Enter your GitHub Repository URL (e.g. https://github.com/your-username/fuzion-academy-android.git): "

if "%REPO_URL%"=="" (
    echo [ERROR] No repository URL entered. Aborting.
    pause
    exit /b 1
)

echo.
echo Initializing Git repository...
git init
git branch -M main

echo Configuring remote...
git remote remove origin 2>nul
git remote add origin %REPO_URL%

echo Adding files...
git add .
git commit -m "feat: initial commit of standalone Fuzion Academy Android app"

echo Pushing to GitHub (this will trigger automated cloud APK builder)...
git push -u origin main

echo.
echo =======================================================
echo   Done! Check the Actions tab in your GitHub repository
echo   to download your compiled APK file!
echo =======================================================
pause
