@echo off
title Open Fuzion Academy in Android Studio
echo =======================================================
echo   Opening Android Project in Android Studio...
echo =======================================================
echo.

set PROJECT_PATH=%~dp0android

REM Check common Android Studio install locations
if exist "C:\Program Files\Android\Android Studio\bin\studio64.exe" (
    start "" "C:\Program Files\Android\Android Studio\bin\studio64.exe" "%PROJECT_PATH%"
    exit /b 0
)

if exist "%LOCALAPPDATA%\Programs\Android Studio\bin\studio64.exe" (
    start "" "%LOCALAPPDATA%\Programs\Android Studio\bin\studio64.exe" "%PROJECT_PATH%"
    exit /b 0
)

echo Android Studio was not found in standard paths.
echo Please open Android Studio manually and select the following directory:
echo %PROJECT_PATH%
echo.
pause
