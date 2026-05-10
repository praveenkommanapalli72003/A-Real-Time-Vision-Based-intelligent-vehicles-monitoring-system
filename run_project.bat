@echo off
echo Starting the Intelligent Vehicle Monitoring System...

echo 1. Starting Backend (Python FastAPI)
start "Backend API" cmd /k "python -m uvicorn backend.main:app --reload"

echo 2. Starting Frontend (React/Vite)
cd frontend
start "Frontend Web App" cmd /k "npm run dev"

echo Both servers are launching in separate windows!
echo Once they start, your application will be available at: http://localhost:5173/
pause