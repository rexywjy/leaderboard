@echo off
setlocal
title Live Leaderboard
rem Klik dua kali file ini untuk membuka Panel Operator + Layar Proyektor.

set "DIR=%~dp0"
set "FILE=%DIR%index.html"
if not exist "%FILE%" (
  echo index.html tidak ditemukan di %DIR%
  pause
  exit /b 1
)
set "URL=file:///%FILE:\=/%"

set "BROWSER="
for %%P in (
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
  "%LocalAppData%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
) do (
  if not defined BROWSER if exist %%P set "BROWSER=%%~P"
)

if not defined BROWSER (
  echo Chrome / Edge tidak ditemukan, membuka dengan browser bawaan...
  start "" "%FILE%"
  exit /b 0
)

echo Membuka Live Leaderboard...
start "" "%BROWSER%" --new-window "%URL%#admin"
timeout /t 2 /nobreak >nul
start "" "%BROWSER%" --new-window --window-size=1280,720 --app="%URL%#display"

echo.
echo Panel Operator dan Layar Proyektor sudah dibuka.
echo Seret jendela Layar Proyektor ke layar proyektor, lalu tekan F untuk layar penuh.
timeout /t 6 >nul
