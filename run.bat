@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Lak Payroll App

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed. Please install Node.js 18+ from https://nodejs.org
  echo.
  echo Download: https://nodejs.org
  pause
  exit /b 1
)

if exist "dist\index.html" (
  echo.
  echo Starting payroll app (ready-to-run version)...
  echo The browser will open automatically at: http://127.0.0.1:3000
  echo Keep this window open while using the app.
  echo.
  start "" cmd /c "timeout /t 2 /nobreak >nul && start http://127.0.0.1:3000"
  node serve-dist.mjs
  pause
  exit /b 0
)

if not exist node_modules (
  echo Installing dependencies...
  call npm install --legacy-peer-deps
  if errorlevel 1 (
    echo [ERROR] npm install failed.
    pause
    exit /b 1
  )
)

echo.
echo Starting payroll app...
echo The browser will open automatically at: http://localhost:3000
echo Keep this window open while using the app.
echo.
start "" cmd /c "timeout /t 4 /nobreak >nul && start http://localhost:3000"
call npm run dev
pause
