#!/bin/bash

# Script de démarrage rapide pour le développement

echo "🚀 Démarrage de Premium E-Commerce..."

# Vérifier si les variables d'environnement existent
if [ ! -f backend/.env ]; then
  echo "❌ Créez d'abord backend/.env"
  exit 1
fi

if [ ! -f frontend/.env ]; then
  echo "❌ Créez d'abord frontend/.env"
  exit 1
fi

# Démarrer PostgreSQL (optionnel si utilisez docker)
echo "📦 Démarrage de la base de données..."
docker-compose up -d postgres

# Attendre que PostgreSQL soit prêt
sleep 5

# Backend
echo "⚙️ Démarrage du backend..."
cd backend
npm install 2>/dev/null
npx prisma migrate deploy 2>/dev/null
npm run dev &
BACKEND_PID=$!

sleep 3

# Frontend
echo "🎨 Démarrage du frontend..."
cd ../frontend
npm install 2>/dev/null
npm run dev &
FRONTEND_PID=$!

echo ""
echo "✅ Tous les services sont lancés!"
echo ""
echo "Frontend: http://localhost:3000"
echo "Backend:  http://localhost:5000"
echo "Database: localhost:5432"
echo ""
echo "Appuyez sur Ctrl+C pour arrêter les services"
echo ""

# Garder le script actif
wait
