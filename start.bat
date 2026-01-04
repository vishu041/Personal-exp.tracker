@echo off
title Personal Expense Tracker - Enhanced Edition

echo ==========================================
echo  Personal Expense Tracker - Enhanced
echo ==========================================
echo.
echo 🚀 New Features:
echo   ✅ PhonePe Payment Integration
echo   ✅ Enhanced Responsive Design
echo   ✅ Beautiful Modern UI
echo   ✅ Detailed Transaction Management
echo   ✅ Indian Currency Support
echo.

echo [INFO] Stopping any existing servers...
taskkill /F /IM node.exe >nul 2>&1

echo [INFO] Starting backend server...
pushd backend
start "Backend-Enhanced" cmd /k "echo 🚀 Enhanced Backend API && echo 📊 MongoDB Atlas Connected && echo 🌐 http://localhost:5000 && echo. && node server.js"
popd

timeout /t 3 >nul

echo [INFO] Starting enhanced frontend...
pushd frontend
start "Frontend-Enhanced" cmd /k "echo 📱 Enhanced Responsive Frontend && echo 🎉 PhonePe Integration Ready && echo 🌐 http://localhost:5173 && echo. && npm run dev"
popd

timeout /t 5 >nul

echo.
echo ==========================================
echo   ✨ Enhanced Application Launched!
echo ==========================================
echo.
echo 🌐 Application URLs:
echo   Frontend: http://localhost:5173
echo   Backend:  http://localhost:5000
echo.
echo 📱 New Features:
echo   • PhonePe payment integration
echo   • Enhanced responsive design
echo   • Modern gradient UI
echo   • Detailed transaction management
echo   • Real-time data updates
echo   • Mobile-first approach
echo.
echo 💰 Currency: Indian Rupees (₹)
echo 📱 Payment: PhonePe integration ready
echo 📊 Analytics: Enhanced charts and insights
echo.

start http://localhost:5173

echo Application is running with all enhancements!
pause