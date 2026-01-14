@echo off
title Pet Adoption Application Launcher
echo ========================================
echo  Pet Adoption Platform Launcher
echo ========================================
echo.
echo Starting Backend Server...
start "Pet Adoption Backend" cmd /k "cd /d "c:\Users\Sumanth Naik\OneDrive\Desktop\REACTJS\project\Projects\backend" && node server.js"
echo Backend started!
echo.
timeout /t 3 /nobreak >nul
echo Starting Frontend Server...
start "Pet Adoption Frontend" cmd /k "cd /d "c:\Users\Sumanth Naik\OneDrive\Desktop\REACTJS\project\Projects\fend" && npm start"
echo Frontend starting...
echo.
echo ========================================
echo Both servers are launching!
echo Backend: http://localhost:5000
echo Frontend: http://localhost:3000
echo ========================================
echo.
echo Keep the server windows open while using the app.
echo You can close this window now.
echo.
pause
