@echo off
REM Verification script to check if Food Calorie Estimator is properly set up
REM Run this to verify everything is in place before starting the app

echo.
echo ==================================
echo   Setup Verification Check
echo ==================================
echo.

REM Check Node.js
echo [1/5] Checking Node.js...
node --version >nul 2>&1
if %errorlevel% equ 0 (
    for /f "tokens=*" %%i in ('node --version') do set node_version=%%i
    echo ✓ Node.js installed: %node_version%
) else (
    echo X Node.js NOT found. Install from https://nodejs.org/
    pause
    exit /b 1
)

REM Check npm
echo [2/5] Checking npm...
npm --version >nul 2>&1
if %errorlevel% equ 0 (
    for /f "tokens=*" %%i in ('npm --version') do set npm_version=%%i
    echo ✓ npm installed: %npm_version%
) else (
    echo X npm NOT found
    pause
    exit /b 1
)

REM Check Python
echo [3/5] Checking Python...
python --version >nul 2>&1
if %errorlevel% equ 0 (
    for /f "tokens=*" %%i in ('python --version') do set python_version=%%i
    echo ✓ Python installed: %python_version%
) else (
    echo X Python NOT found. Install from https://www.python.org/
    pause
    exit /b 1
)

REM Check node_modules
echo [4/5] Checking frontend dependencies...
if exist "node_modules" (
    echo ✓ Frontend dependencies installed (node_modules exists)
) else (
    echo X Frontend dependencies NOT installed
    echo    Run: npm install
    pause
    exit /b 1
)

REM Check backend files
echo [5/5] Checking backend files...
if exist "backend\main.py" if exist "backend\model.py" if exist "backend\requirements.txt" (
    echo ✓ All backend files present
) else (
    echo X Some backend files missing
    pause
    exit /b 1
)

echo.
echo ==================================
echo   ✓ All checks passed!
echo ==================================
echo.
echo To start the application:
echo.
echo Terminal 1 (Backend):
echo   cd backend
echo   venv\Scripts\activate
echo   python main.py
echo.
echo Terminal 2 (Frontend):
echo   npm run dev
echo.
echo Then open http://localhost:5173
echo.
pause
