@echo off
title Sri Kalabyraveshwara Hardware Billing System
echo ==========================================================
echo   Sri Kalabyraveshwara Hardware and Paints Billing System
echo ==========================================================
echo.
echo Starting billing database and network server...
echo Please do not close this window while using the software.
echo.
npm start
if %ERRORLEVEL% neq 0 (
    echo.
    echo Error starting the server. Please ensure Node.js is installed.
    pause
)
