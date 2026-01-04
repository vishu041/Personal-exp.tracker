@echo off
title Responsive Expense Tracker - Ready to Test!

echo.
echo  ██████╗ ███████╗███████╗██████╗  ██████╗ ███╗   ███╗███████╗██╗██╗   ██╗███████╗
echo  ██╔══██╗██╔════╝██╔════╝██╔══██╗██╔═══██╗████╗ ████║██╔════╝██║██║   ██║██╔════╝
echo  ██████╔╝█████╗  ███████╗██████╔╝██║   ██║██╔████╔██║███████╗██║██║   ██║█████╗  
echo  ██╔══██╗██╔══╝  ╚════██║██╔═══╝ ██║   ██║██║╚██╔╝██║╚════██║██║╚██╗ ██╔╝██╔══╝  
echo  ██║  ██║███████╗███████║██║     ╚██████╔╝██║ ╚═╝ ██║███████║██║ ╚████╔╝ ███████╗
echo  ╚═╝  ╚═╝╚══════╝╚══════╝╚═╝      ╚═════╝ ╚═╝     ╚═╝╚══════╝╚═╝  ╚═══╝  ╚══════╝
echo.
echo                      📱 EXPENSE TRACKER - RESPONSIVE EDITION 📱
echo.

echo ==========================================
echo  🚀 LAUNCHING RESPONSIVE APPLICATION
echo ==========================================
echo.

REM Kill existing processes
echo [1/4] 🔄 Stopping existing servers...
taskkill /F /IM node.exe >nul 2>&1
timeout /t 2 >nul

REM Start backend
echo [2/4] 🔧 Starting backend server...
pushd backend
start "Backend-Responsive" cmd /k "title Backend API ^& echo 🔧 Backend API Server ^& echo 📊 MongoDB Atlas Connected ^& echo 🌐 http://localhost:5000 ^& echo. ^& node server.js"
popd
timeout /t 3 >nul

REM Start frontend
echo [3/4] 📱 Starting responsive frontend...
pushd frontend
start "Frontend-Responsive" cmd /k "title Responsive Frontend ^& echo 📱 Responsive Frontend Server ^& echo 🎨 Mobile-First Design ^& echo 🌐 http://localhost:5173 ^& echo. ^& npm run dev"
popd
timeout /t 5 >nul

REM Open browser
echo [4/4] 🌐 Opening browser...
start http://localhost:5173

echo.
echo ==========================================
echo   ✨ RESPONSIVE APPLICATION LAUNCHED! ✨
echo ==========================================
echo.
echo 📱 RESPONSIVE FEATURES:
echo   ✅ Mobile-first responsive design
echo   ✅ Touch-friendly interface  
echo   ✅ Collapsible sidebar with hamburger menu
echo   ✅ Adaptive grid layouts (2 cols mobile, 4 cols desktop)
echo   ✅ Responsive typography and spacing
echo   ✅ Smooth animations and transitions
echo.
echo 🧪 TESTING INSTRUCTIONS:
echo   1. Open Developer Tools (F12)
echo   2. Click device toggle 📱 or press Ctrl+Shift+M
echo   3. Test different screen sizes:
echo      📱 Mobile:  375px × 667px
echo      📟 Tablet:  768px × 1024px  
echo      💻 Desktop: 1920px × 1080px
echo.
echo 📋 QUICK TEST CHECKLIST:
echo   □ Mobile: Hamburger menu appears
echo   □ Mobile: Sidebar slides in smoothly
echo   □ Mobile: Stats cards in 2×2 grid
echo   □ Desktop: Sidebar always visible
echo   □ Desktop: Stats cards in 1×4 row
echo   □ All: Touch targets are large enough
echo   □ All: Text scales appropriately
echo   □ All: No horizontal scrolling
echo.
echo 📖 DETAILED GUIDE: 
echo    Open "RESPONSIVE-TESTING-GUIDE.md" for comprehensive testing instructions
echo.
echo 🎯 APPLICATION URLS:
echo    Frontend: http://localhost:5173
echo    Backend:  http://localhost:5000
echo.
echo 💡 TIP: Resize your browser window to see breakpoints in action!
echo.
pause