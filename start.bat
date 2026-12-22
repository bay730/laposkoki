@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul || (echo Сначала установи Node.js LTS: https://nodejs.org & pause & exit /b 1)
if not exist node_modules call npm install || (echo Не удалось установить зависимости & pause & exit /b 1)
call npm run online
pause
