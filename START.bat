@echo off
echo ========================================
echo   Starting Betting Platform
echo ========================================
echo.

echo [1/3] Starting Backend Server...
start "Backend Server" cmd /k "cd server && npm run start:dev"

timeout /t 3 /nobreak >nul

echo [2/3] Starting Frontend...
start "Frontend App" cmd /k "cd app && npm run dev"

echo.
echo ========================================
echo   Servers Starting...
echo ========================================
echo.
echo Backend: http://localhost:3001/api
echo Frontend: http://localhost:3000
echo.
echo Press any key to exit...
pause >nul

