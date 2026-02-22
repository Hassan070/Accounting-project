@echo off
chcp 65001 >nul
echo Stopping all SOLOU processes...
taskkill /F /IM node.exe >nul 2>&1
echo Done! All processes stopped.
timeout /t 2 /nobreak >nul
