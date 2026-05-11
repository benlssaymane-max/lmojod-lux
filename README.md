# 🛍️ Premium E-Commerce Platform

Une plateforme e-commerce haut de gamme, moderne et professionnelle, conçue pour les marques de luxe.

## ✨ Caractéristiques principales

### Design & UX
- ✅ Design minimaliste et luxueux
- ✅ Interface ultra fluide avec animations
- ✅ Responsive complètement (mobile, tablette, desktop)
- ✅ Couleurs élégantes (noir, blanc, gris, bleu premium)

### Fonctionnalités E-Commerce
- ✅ Catalogue de produits avec filtres avancés
- ✅ Recherche intelligente et fuzzy search
- ✅ Système de notation et avis clients
- ✅ Wishlist / Favoris
- ✅ Panier persistant
- ✅ Paiement sécurisé (Stripe + PayPal)
- ✅ Codes promo et codes de réduction
- ✅ Gestion des stocks en temps réel
- ✅ Suivi des commandes

### Multi-langue & Multi-devise
- ✅ Français, Anglais, Arabe
- ✅ USD, EUR, GBP, MAD
- ✅ Basculage fluide entre devises

### Utilisateur
- ✅ Authentification JWT sécurisée
- ✅ Compte utilisateur complet
- ✅ Historique des commandes
- ✅ Notifications email
- ✅ Adresses de livraison multiples

### Admin & Analytics
- ✅ Dashboard administrateur moderne
- ✅ Gestion des produits
- ✅ Gestion des commandes
- ✅ Analytics et statistiques
- ✅ Rapports de ventes
- ✅ Google Analytics intégré

### Performance & SEO
- ✅ Score PageSpeed élevé
- ✅ SEO technique optimisé
- ✅ Sitemap automatique
- ✅ URLs propres et amicales
- ✅ Images optimisées (WebP)
- ✅ Compression Gzip

### Sécurité
- ✅ HTTPS obligatoire
- ✅ Protection SQL Injection
- ✅ Protection XSS/CSRF
- ✅ Rate limiting
- ✅ Validation des données
- ✅ Sauvegardes automatiques

## 🛠 Stack Technologique

### Frontend
- **Framework**: Next.js 14 (React 18)
- **Styling**: Tailwind CSS
- **State Management**: Context API + Zustand
- **HTTP Client**: Axios
- **Forms**: React Hook Form
- **Animations**: Framer Motion
- **Icons**: Heroicons
- **Charts**: Chart.js

### Backend
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: PostgreSQL + Prisma ORM
- **Authentication**: JWT
- **Payment**: Stripe SDK + PayPal SDK
- **Email**: Nodemailer
- **Validation**: Joi
- **Logging**: Winston
- **Testing**: Jest + Supertest

### Infrastructure & DevOps
- **Hosting**: Vercel (Frontend) + Railway/Heroku (Backend)
- **Database**: Railway PostgreSQL
- **Storage**: AWS S3 (images)
- **CDN**: Cloudflare
- **Email**: SendGrid
- **Analytics**: Google Analytics 4
- **Monitoring**: Sentry

## 📁 Structure du projet

```
ecommerce-premium/
├── backend/
│   ├── src/
│   │   ├── models/           # Modèles de base de données
│   │   ├── routes/           # Routes API
│   │   ├── controllers/       # Logique métier
│   │   ├── middleware/        # Middleware Express
│   │   ├── utils/             # Utilitaires
│   │   ├── config/            # Configuration
│   │   └── server.js          # Point d'entrée
│   ├── package.json
│   ├── .env.example
│   └── Dockerfile
├── frontend/
│   ├── src/
│   │   ├── pages/             # Pages Next.js
│   │   ├── components/        # Composants réutilisables
│   │   ├── styles/            # Styles globaux
│   │   ├── context/           # Context API
│   │   ├── hooks/             # Custom hooks
│   │   ├── utils/             # Utilitaires
│   │   └── app.js             # App principal
│   ├── public/                # Assets statiques
│   ├── package.json
│   ├── next.config.js
│   ├── tailwind.config.js
│   ├── .env.example
│   └── Dockerfile
└── docker-compose.yml         # Docker Compose pour dev

```

## 🚀 Installation & Démarrage

### Prérequis
- Node.js 18+
- npm ou yarn
- PostgreSQL 14+
- Git

### Backend

```bash
cd backend
npm install
cp .env.example .env
# Configurez votre fichier .env
npm run dev
```

### Frontend

```bash
cd frontend
npm install
cp .env.example .env
# Configurez votre fichier .env
npm run dev
```

Accédez à `http://localhost:3000`

## 📊 Base de données

### Tables principales
- `users` - Utilisateurs
- `products` - Produits
- `categories` - Catégories
- `orders` - Commandes
- `order_items` - Articles de commande
- `reviews` - Avis clients
- `wishlists` - Favoris
- `coupons` - Codes promo
- `payments` - Historique des paiements

Voir [DATABASE.md](./DATABASE.md) pour le schéma complet.

## 🔐 Sécurité

- Toutes les données sensibles sont chiffrées
- JWT avec expiration
- Validation des entrées côté client et serveur
- Rates limiting sur les routes critiques
- Audit logging pour les opérations sensibles

## 📈 Performance

- Compression Gzip activée
- Caching HTTP intelligent
- Images optimisées (WebP avec fallback)
- Code splitting automatique
- Lazy loading des composants

## 🌍 Variables d'environnement

Voir `.env.example` dans chaque dossier.

## 📝 Licence

MIT

## 👨‍💻 Support

Pour toute question, consultez la documentation ou ouvrez une issue.

---

**Créé avec ❤️ pour les marques de luxe**
