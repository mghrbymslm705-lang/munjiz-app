@echo off
title نظام المدرسة القرآنية
color 0A

set NODE_ENV=production

echo ===================================
echo   تشغيل نظام المدرسة القرآنية
echo ===================================
echo.

echo [1/2] تشغيل الخادم...
start "QuranSchool" /min cmd /c "set NODE_ENV=production && node --experimental-sqlite server\src\server.js"

echo انتظر 3 ثوانٍ...
timeout /t 3 /noq >nul

echo [2/2] فتح المتصفح...
start http://localhost:4000

echo.
echo ===================================
echo   التطبيق يعمل على:
echo   http://localhost:4000
echo.
echo   المستخدم: admin
echo   كلمة المرور: Admin1234
echo ===================================
echo.
echo اضغط أي زر لإيقاف التطبيق...
pause >nul

taskkill /fi "WINDOWTITLE eq QuranSchool" /f >nul 2>&1
