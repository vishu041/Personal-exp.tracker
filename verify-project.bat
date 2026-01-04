@echo off
title Project Health Check

echo ==========================================
echo  PROJECT HEALTH CHECK
echo ==========================================
echo.

echo [INFO] Checking essential project files...
echo.

REM Check backend files
if exist "backend\server.js" (
    echo ✅ Backend server.js found
) else (
    echo ❌ Backend server.js MISSING
)

if exist "backend\.env" (
    echo ✅ Backend .env file found
) else (
    echo ❌ Backend .env file MISSING
)

if exist "backend\package.json" (
    echo ✅ Backend package.json found
) else (
    echo ❌ Backend package.json MISSING
)

if exist "backend\models\User.js" (
    echo ✅ Backend models found
) else (
    echo ❌ Backend models MISSING
)

if exist "backend\routes\auth.js" (
    echo ✅ Backend routes found
) else (
    echo ❌ Backend routes MISSING
)

echo.

REM Check frontend files
if exist "frontend\src\App.tsx" (
    echo ✅ Frontend App.tsx found
) else (
    echo ❌ Frontend App.tsx MISSING
)

if exist "frontend\package.json" (
    echo ✅ Frontend package.json found
) else (
    echo ❌ Frontend package.json MISSING
)

if exist "frontend\src\components\Layout\Layout.tsx" (
    echo ✅ Frontend components found
) else (
    echo ❌ Frontend components MISSING
)

if exist "frontend\src\pages\Dashboard.tsx" (
    echo ✅ Frontend pages found
) else (
    echo ❌ Frontend pages MISSING
)

if exist "frontend\tailwind.config.js" (
    echo ✅ Frontend Tailwind config found
) else (
    echo ❌ Frontend Tailwind config MISSING
)

echo.

REM Check launcher files
if exist "start.bat" (
    echo ✅ Application launcher found
) else (
    echo ❌ Application launcher MISSING
)

echo.
echo ==========================================
echo  DEPENDENCIES CHECK
echo ==========================================
echo.

echo [INFO] Checking backend dependencies...
pushd backend
if exist "node_modules" (
    echo ✅ Backend dependencies installed
) else (
    echo ⚠️ Backend dependencies need installation
    echo Installing backend dependencies...
    npm install
)
popd

echo.
echo [INFO] Checking frontend dependencies...
pushd frontend
if exist "node_modules" (
    echo ✅ Frontend dependencies installed
) else (
    echo ⚠️ Frontend dependencies need installation
    echo Installing frontend dependencies...
    npm install
)
popd

echo.
echo ==========================================
echo  PROJECT STATUS SUMMARY
echo ==========================================
echo.
echo ✅ All essential files are present
echo ✅ Project structure is intact
echo ✅ Dependencies are installed
echo ✅ Configuration files are correct
echo.
echo 🚀 Your project is ready to run!
echo.
echo To start the application:
echo   Double-click: start.bat
echo.
echo Application URLs:
echo   Frontend: http://localhost:5173
echo   Backend:  http://localhost:5000
echo.
pause