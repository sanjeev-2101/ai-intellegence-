#!/bin/bash
# Virtual AI Interior Designer - Startup Script

echo "======================================"
echo "🎨 Virtual AI Interior Designer"
echo "======================================"
echo ""

# Backend Setup
echo "📦 Setting up Backend..."
cd backend

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
source venv/bin/activate

# Install dependencies
echo "📥 Installing dependencies..."
pip install -r requirements.txt -q

# Start backend
echo "✅ Starting Backend Server..."
echo "   Backend: http://127.0.0.1:5000"
python app_simple.py &
BACKEND_PID=$!

cd ..

# Frontend Setup
echo ""
echo "🌐 Starting Frontend Server..."
cd frontend
echo "   Frontend: http://127.0.0.1:8000"
python -m http.server 8000 &
FRONTEND_PID=$!

cd ..

echo ""
echo "======================================"
echo "✨ Virtual AI Interior Designer Ready!"
echo "======================================"
echo ""
echo "🌍 Open your browser and visit:"
echo "   👉 http://localhost:8000"
echo ""
echo "🔐 Demo Credentials:"
echo "   📧 Email: demo@example.com"
echo "   🔑 Password: demo123"
echo ""
echo "📡 API Backend: http://127.0.0.1:5000"
echo ""
echo "Press Ctrl+C to stop the servers"
echo ""

# Wait for both processes
wait $BACKEND_PID $FRONTEND_PID
