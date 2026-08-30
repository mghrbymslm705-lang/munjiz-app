@echo off
title Quran School Server + Tunnel
echo ===================================
echo   تشغيل نظام المدرسة القرآنية
echo ===================================

echo.
echo [1/2] تشغيل الخادم...
start "Quran School Server" cmd /c "node --experimental-sqlite server\src\server.js"

echo [2/2] تشغيل النفق (Cloudflare Tunnel)...
echo الرابط سيظهر بعد قليل...
"C:\Users\mj\AppData\Local\Temp\opencode\cloudflared.exe" tunnel --url http://localhost:4000
