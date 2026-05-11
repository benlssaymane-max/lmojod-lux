@echo off
REM Script de verification du projet pour Windows

echo.
echo 🔍 Verification du projet Premium E-Commerce...
echo.

REM Afficher la structure
echo 📦 BACKEND
if exist "backend\src\controllers\*.js" (
  echo ✅ Controleurs crees
) else (
  echo ❌ Controleurs non trouves
)

if exist "backend\src\routes\*.js" (
  echo ✅ Routes creees
) else (
  echo ❌ Routes non trouvees
)

echo.
echo 🎨 FRONTEND
if exist "frontend\src\pages\*.js" (
  echo ✅ Pages creees
) else (
  echo ❌ Pages non trouvees
)

if exist "frontend\src\components\*.js" (
  echo ✅ Composants crees
) else (
  echo ❌ Composants non trouves
)

echo.
echo 📚 DOCUMENTATION
if exist "README.md" (
  echo ✅ README.md
)
if exist "INSTALLATION.md" (
  echo ✅ INSTALLATION.md
)
if exist "API_DOCUMENTATION.md" (
  echo ✅ API_DOCUMENTATION.md
)
if exist "PROJECT_SUMMARY.md" (
  echo ✅ PROJECT_SUMMARY.md
)

echo.
echo ⚙️ CONFIGURATION
if exist "docker-compose.yml" (
  echo ✅ docker-compose.yml
)
if exist "backend\.env.example" (
  echo ✅ backend\.env.example
)
if exist "frontend\.env.example" (
  echo ✅ frontend\.env.example
)

echo.
echo ✨ Verification completee!
echo.
echo Prochaines etapes:
echo 1. Lisez PROJECT_SUMMARY.md pour une vue d'ensemble
echo 2. Suivez INSTALLATION.md pour configurer le projet
echo 3. Lancez start-dev.bat pour demarrer le developpement
echo.
