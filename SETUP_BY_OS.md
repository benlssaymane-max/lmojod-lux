# 🚀 GUIDE DE DÉMARRAGE PAR SYSTÈME D'EXPLOITATION

## 🪟 WINDOWS

### Option 1: Docker Desktop (RECOMMANDÉ - Le plus simple)

**Prérequis:**
1. Installer [Docker Desktop](https://www.docker.com/products/docker-desktop)
2. Redémarrer l'ordinateur
3. Ouvrir PowerShell ou CMD

**Commandes:**
```powershell
# Accéder au dossier du projet
cd "C:\Users\AYMANE  BEN\Desktop\ecom work\ecommerce-premium"

# Vérifier que Docker fonctionne
docker --version

# Lancer le projet
docker-compose up -d

# Attendre 2-3 minutes que tout démarre
# Puis accédez à:
# Frontend: http://localhost:3000
# Backend:  http://localhost:5000
# Database: http://localhost:8080
```

**Arrêt:**
```powershell
docker-compose down
```

---

### Option 2: Script Batch (Automatisé)

```batch
# Double-cliquez sur: start-dev.bat

# Ou lancez manuellement:
cd "C:\Users\AYMANE  BEN\Desktop\ecom work\ecommerce-premium"
start-dev.bat
```

---

### Option 3: Installation Manuelle (Sans Docker)

**Prérequis:**
- [Node.js 18+](https://nodejs.org/)
- [PostgreSQL 14+](https://www.postgresql.org/download/windows/)
- [Git](https://git-scm.com/)

**Procédure:**

1. **Terminal 1 - Backend:**
```powershell
cd backend
npm install
copy .env.example .env

# Éditer .env et remplir DATABASE_URL
# Par exemple: postgresql://user:password@localhost:5432/ecommerce_db

npx prisma migrate dev
npm run dev
```

2. **Terminal 2 - Frontend:**
```powershell
cd frontend
npm install
copy .env.example .env
npm run dev
```

3. **Accès:**
- Frontend: http://localhost:3000
- Backend:  http://localhost:5000

---

## 🍎 macOS

### Option 1: Docker Desktop (RECOMMANDÉ)

**Installation:**
1. Installer [Docker Desktop for Mac](https://www.docker.com/products/docker-desktop)
2. Lancer Docker depuis Applications
3. Ouvrir Terminal

**Commandes:**
```bash
# Accéder au projet
cd ~/Desktop/"ecom work"/ecommerce-premium

# Vérifier Docker
docker --version

# Lancer le projet
docker-compose up -d

# Accès:
# Frontend: http://localhost:3000
# Backend:  http://localhost:5000
# Database: http://localhost:8080
```

**Arrêt:**
```bash
docker-compose down
```

---

### Option 2: Script Shell (Automatisé)

```bash
cd ~/Desktop/"ecom work"/ecommerce-premium
chmod +x start-dev.sh
./start-dev.sh
```

---

### Option 3: Installation Manuelle

**Prérequis:**
```bash
# Installer Homebrew (si pas installé)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Installer Node.js
brew install node

# Installer PostgreSQL
brew install postgresql@14
brew services start postgresql@14
```

**Procédure:**

1. **Terminal 1 - Backend:**
```bash
cd backend
npm install
cp .env.example .env

# Éditer .env avec DATABASE_URL
nano .env

npx prisma migrate dev
npm run dev
```

2. **Terminal 2 - Frontend:**
```bash
cd frontend
npm install
cp .env.example .env
npm run dev
```

---

## 🐧 Linux (Ubuntu/Debian)

### Option 1: Docker & Docker Compose (RECOMMANDÉ)

**Installation:**
```bash
# Installer Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Ajouter votre utilisateur au groupe docker
sudo usermod -aG docker $USER
newgrp docker

# Vérifier
docker --version
docker-compose --version
```

**Lancer le projet:**
```bash
cd ~/Desktop/"ecom work"/ecommerce-premium
docker-compose up -d

# Logs
docker-compose logs -f

# Accès:
# Frontend: http://localhost:3000
# Backend:  http://localhost:5000
# Database: http://localhost:8080
```

---

### Option 2: Script Shell

```bash
cd ~/Desktop/"ecom work"/ecommerce-premium
chmod +x start-dev.sh
./start-dev.sh
```

---

### Option 3: Installation Manuelle

**Prérequis:**
```bash
# Update système
sudo apt-get update
sudo apt-get upgrade

# Node.js
curl -sL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# PostgreSQL
sudo apt-get install -y postgresql postgresql-contrib

# Démarrer PostgreSQL
sudo systemctl start postgresql
```

**Procédure:**

1. **Terminal 1 - Backend:**
```bash
cd backend
npm install
cp .env.example .env

# Éditer .env
nano .env
# Mettre DATABASE_URL: postgresql://postgres:password@localhost:5432/ecommerce_db

npx prisma migrate dev
npm run dev
```

2. **Terminal 2 - Frontend:**
```bash
cd frontend
npm install
cp .env.example .env
npm run dev
```

---

## 🆘 DÉPANNAGE MULTIPLATEFORME

### Docker ne démarre pas

```bash
# Vérifier l'installation
docker --version

# Redémarrer Docker
# Windows: Redémarrer Docker Desktop depuis le menu
# Mac: Quitter et relancer Docker depuis Applications
# Linux: sudo systemctl restart docker
```

### Port déjà utilisé

```bash
# Windows (PowerShell)
netstat -ano | findstr :3000
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -i :3000
lsof -i :5000
kill -9 <PID>
```

### Erreur de base de données

```bash
# Vérifier que PostgreSQL fonctionne

# Docker (automatique)
docker-compose logs postgres

# Manuel Windows
# Services > PostgreSQL arrêté/démarré?

# Mac
brew services list

# Linux
sudo systemctl status postgresql
```

### Erreur npm

```bash
# Nettoyer cache npm
npm cache clean --force

# Réinstaller dépendances
rm -rf node_modules
npm install

# Mise à jour npm
npm install -g npm@latest
```

---

## 📊 VÉRIFICATIONS APRÈS DÉMARRAGE

```bash
# 1. Vérifier que tout fonctionne
docker-compose ps

# 2. Consulter les logs
docker-compose logs -f backend
docker-compose logs -f frontend

# 3. Tester les endpoints
curl http://localhost:5000/api/products
curl http://localhost:3000

# 4. Accéder à Prisma Studio
npx prisma studio
# Accès: http://localhost:5555

# 5. Vérifier la base de données
# Accès: http://localhost:8080
# User: ecommerce
# Pass: ecommerce_password
```

---

## 🔧 COMMANDES UTILES (Tous systèmes)

```bash
# Arrêter tous les services
docker-compose down

# Redémarrer un service
docker-compose restart backend
docker-compose restart frontend

# Voir tous les containers
docker-compose ps

# Logs en temps réel
docker-compose logs -f

# Nettoyer les volumes (ATTENTION: Données perdues!)
docker-compose down -v

# Rebuild les images
docker-compose build

# Voir les images Docker
docker images

# Supprimer une image
docker rmi <IMAGE_ID>
```

---

## 📱 ACCÈS AUX SERVICES

| Service | URL | Credentials |
|---------|-----|-------------|
| Frontend | http://localhost:3000 | - |
| Backend | http://localhost:5000 | - |
| Database Admin | http://localhost:8080 | User=ecommerce<br/>Pass=ecommerce_password |
| Prisma Studio | http://localhost:5555 | (local) |

---

## 🎯 PROCHAINES ÉTAPES

1. **Lancer le projet** selon votre OS (voir instructions ci-dessus)
2. **Accéder au frontend** à http://localhost:3000
3. **Tester les fonctionnalités**
4. **Lire QUICK_START.md** pour plus de détails
5. **Consulter PROJECT_SUMMARY.md** pour la vue d'ensemble

---

## 💡 CONSEIL FINAL

**Docker est votre ami!** 

Il gère:
- ✅ Installation de PostgreSQL
- ✅ Création de la base de données
- ✅ Migration des données
- ✅ Lancement du backend
- ✅ Lancement du frontend
- ✅ Réseau entre services
- ✅ Volumes de données

**Utilisez Docker et évitez les tracas d'installation manuelle! 🐳**

---

Besoin d'aide? Consultez:
- Documentation complète: `README.md`, `INSTALLATION.md`
- Logs: `docker-compose logs -f`
- Community: Stack Overflow, GitHub Issues

Bon démarrage! 🚀
