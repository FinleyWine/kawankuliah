@echo off
title KawanKuliah Full-Stack Server
cd /d "%~dp0"

set "PATH=C:\Program Files\nodejs;%PATH%"

where node >nul 2>nul
if %errorlevel% neq 0 (
  echo [ERROR] Node.js belum ditemukan di PATH. Pastikan Node.js LTS sudah terpasang.
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Memasang dependency server untuk pertama kali...
  call npm.cmd install --no-audit --no-fund
)

echo.
echo Menjalankan server KawanKuliah...
echo Tekan Ctrl+C untuk menghentikan server.
echo.
start "" "http://localhost:3000"
node server/index.js
pause
