@echo off
chcp 65001 >nul

REM Set project root directory path
REM Modify this if script is placed on desktop, e.g., set PROJECT_PATH=D:\Code\create_and_magic
set PROJECT_PATH=D:\Code\create_and_magic

REM Remove trailing backslash if exists
if "%PROJECT_PATH:~-1%"=="\" set PROJECT_PATH=%PROJECT_PATH:~0,-1%

echo ========================================
echo       Start Coin Tracker App
echo ========================================
echo.
echo Project Path: %PROJECT_PATH%
echo.

echo [1/2] Starting backend service...
cd /d "%PROJECT_PATH%\backend"
start "CoinTracker-Backend" cmd /k "mvn spring-boot:run"
echo Backend service is starting...
echo.

echo [2/2] Starting frontend service...
cd /d "%PROJECT_PATH%\frontend"
start "CoinTracker-Frontend" cmd /k "npm run dev"
echo Frontend service is starting...
echo.

echo ========================================
echo Start completed!
echo Backend: http://localhost:8080
echo Frontend: http://localhost:5173
echo ========================================
echo.
echo Press any key to close this window (services will continue running)...
pause >nul