@echo off
echo 🚀 Starting LinkedIn Clone Application...
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is not installed. Please install Python 3.8 or higher.
    pause
    exit /b 1
)

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed. Please install Node.js 16 or higher.
    pause
    exit /b 1
)

echo ✅ Prerequisites check passed!
echo.

REM Start backend
echo 🔧 Starting Flask Backend...
cd backend

REM Create virtual environment if it doesn't exist
if not exist "venv" (
    echo 📦 Creating virtual environment...
    python -m venv venv
)

REM Activate virtual environment
echo 🔌 Activating virtual environment...
call venv\Scripts\activate.bat

REM Install dependencies
echo 📥 Installing Python dependencies...
pip install -r requirements.txt

REM Initialize database
echo 🗄️  Initializing database...
python init_db.py

REM Start Flask server in background
echo 🚀 Starting Flask server on http://localhost:5001...
start "Flask Backend" python app.py

cd ..

REM Start frontend
echo.
echo ⚛️  Starting React Frontend...
cd frontend

REM Install dependencies
echo 📥 Installing Node.js dependencies...
npm install

REM Start React development server
echo 🚀 Starting React development server on http://localhost:3000...
start "React Frontend" npm start

cd ..

echo.
echo 🎉 LinkedIn Clone is starting up!
echo.
echo 📱 Frontend: http://localhost:3000
echo 🔧 Backend API: http://localhost:5001
echo.
echo 👤 Demo Accounts:
echo    Email: demo@example.com ^| Password: demo123
echo    Email: admin@example.com ^| Password: admin123
echo.
echo Both servers are now running in separate windows.
echo Close the terminal windows to stop the servers.
pause
