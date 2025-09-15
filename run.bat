@echo off
chcp 65001 >nul
color 0A
cls

:menu
echo.
echo ============================================
echo   🚀 Location-based Social ChatApp
echo   Development Environment Manager
echo ============================================
echo.
echo Choose an option:
echo.
echo [1] Start Development (Frontend + Backend)
echo [2] Start Frontend Only
echo [3] Start Backend Only
echo [4] Run Tests
echo [5] Build for Production
echo [6] Clean Build Artifacts
echo [7] Show Server Status
echo [8] Exit
echo.
set /p choice="Enter your choice (1-8): "

if "%choice%"=="1" goto start_dev
if "%choice%"=="2" goto start_frontend
if "%choice%"=="3" goto start_backend
if "%choice%"=="4" goto run_tests
if "%choice%"=="5" goto build_prod
if "%choice%"=="6" goto clean_artifacts
if "%choice%"=="7" goto server_status
if "%choice%"=="8" goto exit_app

echo Invalid choice. Please try again.
timeout /t 2 >nul
goto menu

:start_dev
cls
echo ============================================
echo   🚀 Starting Development Environment
echo ============================================
echo.
echo Starting both frontend and backend servers...
echo.
echo [1/2] Starting Backend API Server...
start "Backend API" cmd /k "cd /d %~dp0 && npm run dev:api"
echo ✅ Backend starting on http://localhost:3001
echo.
timeout /t 2 >nul
echo [2/2] Starting Frontend Web App...
start "Frontend Web" cmd /k "cd /d %~dp0 && npm run dev:web"
echo ✅ Frontend starting on http://localhost:5173
echo.
echo ============================================
echo   🎉 Both servers started successfully!
echo ============================================
echo.
echo Frontend: http://localhost:5173
echo Backend:  http://localhost:3001
echo.
echo Press any key to return to menu...
pause >nul
goto menu

:start_frontend
cls
echo ============================================
echo   ⚛️ Starting Frontend Only
echo ============================================
echo.
echo Starting React development server...
echo.
cd /d %~dp0
npm run dev:web
goto menu

:start_backend
cls
echo ============================================
echo   🟢 Starting Backend Only
echo ============================================
echo.
echo Starting Node.js API server...
echo.
cd /d %~dp0
npm run dev:api
goto menu

:run_tests
cls
echo ============================================
echo   🧪 Running Test Suite
echo ============================================
echo.
echo Running tests for frontend and backend...
echo.
cd /d %~dp0

echo [1/2] Running Frontend Tests...
npm run test:web
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ Frontend tests failed!
    echo.
    goto test_failed
)

echo.
echo ✅ Frontend tests passed!
echo.

echo [2/2] Running Backend Tests...
npm run test:api
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ Backend tests failed!
    echo.
    goto test_failed
)

echo.
echo ✅ All tests passed successfully!
echo.
goto test_complete

:test_failed
echo Press any key to return to menu...
pause >nul
goto menu

:test_complete
echo Press any key to return to menu...
pause >nul
goto menu

:build_prod
cls
echo ============================================
echo   🏗️ Building for Production
echo ============================================
echo.
echo Building project for production deployment...
echo.
cd /d %~dp0

echo [1/2] Building Frontend...
npm run build:web
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ Frontend build failed!
    echo.
    goto build_failed
)

echo.
echo ✅ Frontend build completed!
echo.

echo [2/2] Building Backend...
npm run build:api
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ Backend build failed!
    echo.
    goto build_failed
)

echo.
echo ✅ All builds completed successfully!
echo.
echo Production builds ready in:
echo - Frontend: apps/web/dist/
echo - Backend:  apps/api/dist/
echo.
goto build_complete

:build_failed
echo Press any key to return to menu...
pause >nul
goto menu

:build_complete
echo Press any key to return to menu...
pause >nul
goto menu

:clean_artifacts
cls
echo ============================================
echo   🧹 Cleaning Build Artifacts
echo ============================================
echo.
echo Removing build artifacts and cache...
echo.

cd /d %~dp0

if exist "apps\web\dist" (
    echo Removing frontend dist directory...
    rmdir /s /q "apps\web\dist"
    echo ✅ Frontend dist removed
)

if exist "apps\api\dist" (
    echo Removing backend dist directory...
    rmdir /s /q "apps\api\dist"
    echo ✅ Backend dist removed
)

if exist "node_modules" (
    echo Removing root node_modules...
    rmdir /s /q "node_modules"
    echo ✅ Root node_modules removed
)

if exist "apps\web\node_modules" (
    echo Removing frontend node_modules...
    rmdir /s /q "apps\web\node_modules"
    echo ✅ Frontend node_modules removed
)

if exist "apps\api\node_modules" (
    echo Removing backend node_modules...
    rmdir /s /q "apps\api\node_modules"
    echo ✅ Backend node_modules removed
)

echo.
echo ✅ Cleanup completed!
echo.
echo Note: Run 'npm install' to reinstall dependencies
echo.
echo Press any key to return to menu...
pause >nul
goto menu

:server_status
cls
echo ============================================
echo   📊 Server Status Check
echo ============================================
echo.
echo Checking running processes...
echo.

netstat -ano | findstr :5173 >nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Frontend server is running on port 5173
) else (
    echo ❌ Frontend server is not running
)

netstat -ano | findstr :3001 >nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Backend server is running on port 3001
) else (
    echo ❌ Backend server is not running
)

echo.
echo Server URLs when running:
echo - Frontend: http://localhost:5173
echo - Backend:  http://localhost:3001
echo - Health:    http://localhost:3001/health
echo.
echo Press any key to return to menu...
pause >nul
goto menu

:exit_app
cls
echo ============================================
echo   👋 Goodbye!
echo ============================================
echo.
echo Thank you for using Location-based Social ChatApp
echo Development Environment Manager
echo.
echo Have a great day! 🚀
echo.
timeout /t 2 >nul
exit

echo.
goto menu

