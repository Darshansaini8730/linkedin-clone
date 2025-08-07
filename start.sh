#!/bin/bash

echo "🚀 Starting LinkedIn Clone Application..."
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8 or higher."
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 16 or higher."
    exit 1
fi

echo "✅ Prerequisites check passed!"
echo ""

# Start backend
echo "🔧 Starting Flask Backend..."
cd backend

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "🔌 Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "📥 Installing Python dependencies..."
pip install -r requirements.txt

# Initialize database
echo "🗄️  Initializing database..."
python init_db.py

# Start Flask server in background
echo "🚀 Starting Flask server on http://localhost:5001..."
python app.py &
BACKEND_PID=$!

cd ..

# Start frontend
echo ""
echo "⚛️  Starting React Frontend..."
cd frontend

# Install dependencies
echo "📥 Installing Node.js dependencies..."
npm install

# Start React development server
echo "🚀 Starting React development server on http://localhost:3000..."
npm start &
FRONTEND_PID=$!

cd ..

echo ""
echo "🎉 LinkedIn Clone is starting up!"
echo ""
echo "📱 Frontend: http://localhost:3000"
echo "🔧 Backend API: http://localhost:5001"
echo ""
echo "👤 Demo Accounts:"
echo "   Email: demo@example.com | Password: demo123"
echo "   Email: admin@example.com | Password: admin123"
echo ""
echo "Press Ctrl+C to stop both servers"

# Wait for user to stop
trap "echo ''; echo '🛑 Stopping servers...'; kill $BACKEND_PID $FRONTEND_PID; exit" INT
wait
