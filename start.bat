@echo off
chcp 65001 >nul
echo ========================================
echo    SOLOU - Starting Application
echo ========================================
echo.

:: Stop any existing node processes
echo [1/4] Stopping old processes...
taskkill /F /IM node.exe >nul 2>&1
timeout /t 2 /nobreak >nul

:: Start Server
echo [2/4] Starting Server (port 5000)...
cd /d "%~dp0server"
start "SOLOU-Server" cmd /k "node src/index.js"

:: Wait for server to start
echo [3/4] Waiting for server to be ready...
timeout /t 5 /nobreak >nul

:: Start Client
echo [4/4] Starting Client (port 3000)...
cd /d "%~dp0client"
start "SOLOU-Client" cmd /k "set BROWSER=none && npm start"

echo.
echo ========================================
echo    Server: http://localhost:5000
echo    Client: http://localhost:3000
echo ========================================
echo.
echo Press any key to exit this window...
pause >nul
