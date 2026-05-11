# ⚡ QUICK START GUIDE

Bienvenue! Vous avez un **site e-commerce premium complètement fonctionnel**. Voici comment le lancer en moins de 10 minutes.

## 1. Accédez au projet
```bash
cd "C:\Users\AYMANE  BEN\Desktop\ecom work\ecommerce-premium"
```

## 2. Ouvrez le dossier dans VS Code
```bash
code .
```

## 3. Lancez avec Docker (RECOMMANDÉ - Le plus facile)

### Prérequis
- Docker Desktop installé ([Télécharger](https://www.docker.com/products/docker-desktop))
- Accès internet

### Commande
```bash
docker-compose up -d
```

### Accès
- **Frontend**: http://localhost:3000
- **Backend**: http://localhost:5000
- **Adminer (Base de données)**: http://localhost:8080

### Arrêt
```bash
docker-compose down
```

---

## Alternative: Installation manuelle (sans Docker)

### Prérequis
- Node.js 18+ ([Télécharger](https://nodejs.org/))
- PostgreSQL 14+ ([Télécharger](https://www.postgresql.org/download/))

### Backend
```bash
cd backend
npm install
cp .env.example .env
# Modifiez .env avec votre DATABASE_URL PostgreSQL
npx prisma migrate dev
npm run dev
```

### Frontend (Nouvelle fenêtre/terminal)
```bash
cd frontend
npm install
cp .env.example .env
npm run dev
```

### Accès
- Frontend: http://localhost:3000
- Backend: http://localhost:5000

---

## 4. Première utilisation

### Créer un compte
1. Allez à http://localhost:3000
2. Cliquez sur "Inscription"
3. Remplissez le formulaire
4. Connectez-vous

### Ajouter des produits (Mode admin)
1. Accédez à la base de données Adminer: http://localhost:8080
2. Connectez-vous avec:
   - Serveur: postgres
   - Login: ecommerce
   - Mot de passe: ecommerce_password
   - Base: ecommerce_db

3. Allez à la table `products` et ajoutez des articles

### Tester un achat
1. Naviguez vers "Boutique"
2. Ajoutez un produit au panier
3. Allez au panier et cliquez "Procéder au paiement"
4. Utilisez un numéro de test Stripe: **4242 4242 4242 4242**
5. Date: n'importe quelle date future
6. CVC: n'importe quel code à 3 chiffres

---

## 📁 Fichiers importants

| Fichier | Description |
|---------|------------|
| `README.md` | Aperçu général |
| `PROJECT_SUMMARY.md` | Résumé complet du projet |
| `INSTALLATION.md` | Guide installation détaillé |
| `API_DOCUMENTATION.md` | Endpoints API |
| `docker-compose.yml` | Configuration Docker |
| `backend/.env.example` | Variables backend |
| `frontend/.env.example` | Variables frontend |

---

## 🆘 Problèmes courants

### Docker ne démarre pas
```bash
# Vérifier que Docker est installé
docker --version

# Redémarrer Docker Desktop
# Puis relancer: docker-compose up -d
```

### Port déjà en utilisation
```bash
# Windows - Tuer le processus
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -i :5000
kill -9 <PID>
```

### Erreur de connexion à la base
- Assurez-vous que `DATABASE_URL` est correct dans `backend/.env`
- Vérifiez que PostgreSQL est en cours d'exécution
- Avec Docker, c'est automatique

### La page frontend ne charge pas
- Vérifiez que `NEXT_PUBLIC_API_URL` est correct dans `frontend/.env`
- Par défaut: `http://localhost:5000/api`

---

## 🚀 Prochaines étapes

### Immédiatement
1. Lire `PROJECT_SUMMARY.md` pour comprendre la structure
2. Ajouter quelques produits de test
3. Tester le flux d'achat complet

### Avant la production
1. Créer un compte Stripe (https://stripe.com)
2. Créer un compte SendGrid pour les emails (https://sendgrid.com)
3. Configurer les variables d'environnement en production
4. Déployer sur Vercel (frontend) + Railway/Heroku (backend)

### Pour plus d'info
- Voir `INSTALLATION.md` pour la configuration détaillée
- Voir `API_DOCUMENTATION.md` pour les endpoints
- Consultez `MIGRATIONS.md` pour la gestion de la base

---

## 💡 Tips utiles

```bash
# Voir les logs en temps réel
docker-compose logs -f

# Accéder à la console PostgreSQL
docker exec -it ecommerce_db psql -U ecommerce -d ecommerce_db

# Builder les images (si changements majeurs)
docker-compose build

# Redémarrer un service
docker-compose restart backend
docker-compose restart frontend
```

---

## ✨ Vous êtes prêt!

Votre site e-commerce premium est maintenant prêt. **Bon codage!** 🎉

**Questions?** Consultez les fichiers de documentation ou le README.

---

**Créé avec ❤️ pour les e-commerces premium | Last updated: 2024**
