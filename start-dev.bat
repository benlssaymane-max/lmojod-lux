@echo off
REM Script de démarrage pour Windows

echo.
echo 🚀 Demarrage de Premium E-Commerce...
echo.

REM Verifier les fichiers .env
if not exist "backend\.env" (
  echo ❌ Creez d'abord backend\.env
  exit /b 1
)

if not exist "frontend\.env" (
  echo ❌ Creez d'abord frontend\.env
  exit /b 1
)

REM Demarrer les services dans des fenetres separees

echo.
echo ⚙️ Demarrage du backend...
start "Backend - Premium E-Commerce" cmd /k "cd backend && npm run dev"

timeout /t 3 /nobreak

echo.
echo 🎨 Demarrage du frontend...
start "Frontend - Premium E-Commerce" cmd /k "cd frontend && npm run dev"

echo.
echo ✅ Tous les services sont lances!
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:5000
echo.
echo Fermez les fenetres pour arreter les services.
