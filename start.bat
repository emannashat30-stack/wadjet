@echo off
echo Starting Wadjet GRC...
echo.
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo.
echo Press Ctrl+C to stop both servers
echo.

start "Backend" cmd /k "cd backend && pnpm dev"
timeout /t 3 /nobreak >nul
start "Frontend" cmd /k "cd frontend && pnpm dev"

echo.
echo Servers starting...
echo Check the new terminal windows for logs
pause
