# Guide d'Installation Complet

## 🚀 Démarrage Rapide

### 1. Prérequis

- Node.js 18+ ([Télécharger](https://nodejs.org/))
- PostgreSQL 14+ ([Télécharger](https://www.postgresql.org/download/))
- Docker & Docker Compose (Optionnel, pour déploiement facile)
- Git

### 2. Installation Backend

```bash
# Naviguer au dossier backend
cd backend

# Installer les dépendances
npm install

# Créer le fichier .env
cp .env.example .env

# Éditer .env avec vos variables
# - DATABASE_URL
# - JWT_SECRET
# - STRIPE_SECRET_KEY
# - PAYPAL_CLIENT_ID
# etc.

# Générer le client Prisma
npx prisma generate

# Créer les tables (migration)
npx prisma migrate dev

# Seed la base de données (optionnel)
npm run seed

# Démarrer le serveur
npm run dev
```

Le backend sera disponible à: `http://localhost:5000`

### 3. Installation Frontend

```bash
# Naviguer au dossier frontend
cd frontend

# Installer les dépendances
npm install

# Créer le fichier .env
cp .env.example .env

# Éditer .env avec:
# NEXT_PUBLIC_API_URL=http://localhost:5000/api
# NEXT_PUBLIC_STRIPE_KEY=votre_clé_publique

# Démarrer le serveur de développement
npm run dev
```

Le frontend sera disponible à: `http://localhost:3000`

## 🐳 Déploiement avec Docker

### Installation rapide avec Docker Compose

```bash
# À la racine du projet
docker-compose up -d
```

Cela va:
1. Créer et démarrer la base de données PostgreSQL
2. Construire et démarrer le backend
3. Construire et démarrer le frontend

Accédez à:
- Frontend: `http://localhost:3000`
- Backend API: `http://localhost:5000/api`
- Base de données: `localhost:5432`

### Arrêter les services

```bash
docker-compose down
```

### Voir les logs

```bash
docker-compose logs -f backend
docker-compose logs -f frontend
```

## 📊 Configuration de la Base de Données

### Migrations Prisma

```bash
# Créer une nouvelle migration
npx prisma migrate dev --name add_feature

# Appliquer les migrations en production
npx prisma migrate deploy

# Afficher l'état de la migration
npx prisma migrate status

# Réinitialiser la base (⚠️ DATA LOSS)
npx prisma migrate reset
```

### Seed de données

Créez un fichier `backend/src/utils/seedDatabase.js`:

```javascript
const { PrismaClient } = require('@prisma/client');
const bcrypt = require('bcryptjs');

const prisma = new PrismaClient();

async function main() {
  // Créer un utilisateur admin
  const admin = await prisma.user.create({
    data: {
      email: 'admin@ecommerce.com',
      password: await bcrypt.hash('Admin123456', 10),
      firstName: 'Admin',
      lastName: 'User',
      role: 'ADMIN',
    },
  });

  console.log('✅ Admin créé:', admin.email);

  // Créer des catégories
  const categories = await prisma.category.createMany({
    data: [
      { name: 'Électronique', slug: 'electronique' },
      { name: 'Vêtements', slug: 'vetements' },
      { name: 'Livres', slug: 'livres' },
    ],
  });

  console.log('✅ Catégories créées');
}

main()
  .catch(console.error)
  .finally(() => prisma.$disconnect());
```

Puis exécutez:
```bash
npm run seed
```

## 🔑 Variables d'Environnement Importants

### Backend (.env)

```env
# Database
DATABASE_URL="postgresql://user:password@localhost:5432/ecommerce_db"

# JWT
JWT_SECRET="your-super-secret-key"
JWT_EXPIRE="7d"

# Stripe
STRIPE_SECRET_KEY="sk_test_..."
STRIPE_PUBLIC_KEY="pk_test_..."

# PayPal
PAYPAL_CLIENT_ID="your-paypal-id"
PAYPAL_CLIENT_SECRET="your-paypal-secret"
PAYPAL_MODE="sandbox"

# Email
SMTP_HOST="smtp.gmail.com"
SMTP_PORT=587
SMTP_USER="your-email@gmail.com"
SMTP_PASS="your-app-password"

# URLs
API_URL="http://localhost:5000"
CLIENT_URL="http://localhost:3000"
NODE_ENV="development"
```

### Frontend (.env)

```env
NEXT_PUBLIC_API_URL="http://localhost:5000/api"
NEXT_PUBLIC_STRIPE_KEY="pk_test_..."
NEXT_PUBLIC_GOOGLE_ANALYTICS_ID="G-..."
```

## 🚢 Déploiement en Production

### Frontend (Vercel)

1. Connectez-vous à [Vercel](https://vercel.com)
2. Importez le dossier `frontend`
3. Configurez les variables d'environnement
4. Déployez

### Backend (Railway/Heroku)

#### Avec Railway

```bash
# Installer Railway CLI
npm i -g @railway/cli

# Se connecter
railway login

# Initialiser le projet
railway init

# Déployer
railway up
```

#### Avec Heroku

```bash
# Installer Heroku CLI
heroku login
heroku create your-app-name
git push heroku main
```

## 🔍 Tests

### Backend

```bash
# Tests unitaires
npm test

# Tests avec couverture
npm test -- --coverage

# Tests en continu
npm test -- --watch
```

### Frontend

```bash
# Tests
npm test

# Build test
npm run build
```

## 📱 Commandes Utiles

### Backend

```bash
npm run dev        # Mode développement
npm start          # Mode production
npm run lint       # Vérifier le code
npm run migrate    # Exécuter migrations
npm run seed       # Seed la base de données
```

### Frontend

```bash
npm run dev        # Mode développement
npm run build      # Build pour production
npm start          # Servir la build
npm run lint       # Vérifier le code
npm run export     # Exporter en static
```

## 🆘 Troubleshooting

### Port déjà utilisé

```bash
# Trouver le PID utilisant le port 5000
lsof -i :5000

# Tuer le processus
kill -9 <PID>

# Ou utiliser un autre port
PORT=3001 npm run dev
```

### Erreur de base de données

```bash
# Réinitialiser la base de données
npx prisma migrate reset

# Ou vérifier la connexion
psql postgresql://user:password@localhost:5432/ecommerce_db
```

### Problèmes de CORS

Vérifiez dans `backend/src/server.js`:
```javascript
cors({
  origin: process.env.CLIENT_URL,
  credentials: true,
})
```

### Token JWT invalide

Assurez-vous que `JWT_SECRET` est identique sur frontend et backend.

## 📞 Support

Pour plus d'aide:
- 📧 Consultez la documentation
- 🐙 Ouvrez une issue GitHub
- 💬 Contactez le support

---

**🎉 Félicitations! Votre plateforme e-commerce premium est prête à fonctionner!**
