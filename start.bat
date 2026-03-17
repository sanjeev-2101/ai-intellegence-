@echo off
REM Virtual AI Interior Designer - Windows Startup Script

echo.
echo ======================================
echo  Virtual AI Interior Designer
echo ======================================
echo.

REM Backend Setup
echo Setting up Backend...
cd backend

REM Activate virtual environment
call venv\Scripts\activate.bat

REM Install dependencies (uncomment if needed)
REM pip install -r requirements.txt

REM Start backend in a new window
echo Starting Backend Server...
echo.
start "Virtual AI Interior Designer - Backend" cmd /k ".\venv\Scripts\python.exe app_simple.py"

cd ..

REM Wait a moment for backend to start
timeout /t 2 /nobreak

REM Frontend Setup
echo.
echo Starting Frontend Server...
cd frontend
start "Virtual AI Interior Designer - Frontend" cmd /k "python -m http.server 8000"

cd ..

echo.
echo ======================================
echo  Virtual AI Interior Designer Ready!
echo ======================================
echo.
echo Open your browser and visit:
echo    https://localhost:8000
echo.
echo Demo Credentials:
echo    Email: demo@example.com
echo    Password: demo123
echo.
echo Backend API: http://127.0.0.1:5000
echo Frontend: http://127.0.0.1:8000
echo.
pause
