#!/bin/bash
# Script de vérification du projet

echo "🔍 Vérification du projet Premium E-Commerce..."
echo ""

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Fonction pour compter les fichiers
count_files() {
  find "$1" -type f ! -path "*/node_modules/*" ! -path "*/.next/*" ! -path "*/\.*" | wc -l
}

# Backend
echo "📦 BACKEND"
echo "├── Contrôleurs: $(find backend/src/controllers -name '*.js' 2>/dev/null | wc -l)"
echo "├── Routes: $(find backend/src/routes -name '*.js' 2>/dev/null | wc -l)"
echo "├── Middleware: $(find backend/src/middleware -name '*.js' 2>/dev/null | wc -l)"
echo "├── Utils: $(find backend/src/utils -name '*.js' 2>/dev/null | wc -l)"
echo "└── Fichiers: $(count_files "$PROJECT_ROOT/backend")"

# Frontend
echo ""
echo "🎨 FRONTEND"
echo "├── Pages: $(find frontend/src/pages -name '*.js' 2>/dev/null | wc -l)"
echo "├── Composants: $(find frontend/src/components -name '*.js' 2>/dev/null | wc -l)"
echo "├── Context: $(find frontend/src/context -name '*.js' 2>/dev/null | wc -l)"
echo "├── Utils: $(find frontend/src/utils -name '*.js' 2>/dev/null | wc -l)"
echo "└── Fichiers: $(count_files "$PROJECT_ROOT/frontend")"

# Documentation
echo ""
echo "📚 DOCUMENTATION"
echo "├── README.md"
echo "├── INSTALLATION.md"
echo "├── API_DOCUMENTATION.md"
echo "├── PROJECT_SUMMARY.md"
echo "└── .gitignore"

# Configuration
echo ""
echo "⚙️ CONFIGURATION"
if [ -f "docker-compose.yml" ]; then echo "✅ docker-compose.yml"; else echo "❌ docker-compose.yml"; fi
if [ -f "backend/.env.example" ]; then echo "✅ backend/.env.example"; else echo "❌ backend/.env.example"; fi
if [ -f "frontend/.env.example" ]; then echo "✅ frontend/.env.example"; else echo "❌ frontend/.env.example"; fi

echo ""
echo "✨ Vérification complétée!"
