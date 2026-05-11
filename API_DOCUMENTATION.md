# Architecture API Premium E-Commerce

## 📋 Vue d'ensemble

L'API est construite avec Express.js et Prisma ORM, suivant une architecture RESTful avec authentification JWT.

## 🏗️ Architecture

```
Backend/
├── src/
│   ├── config/          # Configuration (BD, env)
│   ├── controllers/      # Logique métier
│   ├── middleware/       # Authentification, validation
│   ├── models/           # (Prisma schemas)
│   ├── routes/           # Définition des routes
│   ├── utils/            # Utilitaires (email, paiement)
│   └── server.js         # Point d'entrée
└── prisma/
    └── schema.prisma    # Schéma de la BD
```

## 🔐 Authentification

### Flux d'authentification

```
1. User registers/logs in
   POST /api/auth/register
   POST /api/auth/login

2. Backend génère JWT
   Token = JWT(userId, secret)

3. Client stocke le token
   localStorage.setItem('token', token)

4. Chaque requête protégée
   Authorization: Bearer <token>

5. Middleware vérifie le token
   verifyToken(token) -> userId
```

### Middleware d'authentification

```javascript
const protect = asyncHandler(async (req, res, next) => {
  const token = req.headers.authorization?.split(' ')[1];
  if (!token) throw new AppError('Non authentifié', 401);
  
  const decoded = verifyToken(token);
  req.user = await prisma.user.findUnique({ where: { id: decoded.userId } });
  next();
});
```

## 📡 Endpoints API

### Authentication
```
POST   /api/auth/register              # Créer un compte
POST   /api/auth/login                 # Se connecter
GET    /api/auth/profile       [Auth]  # Voir le profil
PUT    /api/auth/profile       [Auth]  # Modifier le profil
POST   /api/auth/change-password [Auth]# Changer mot de passe
POST   /api/auth/addresses     [Auth]  # Ajouter adresse
GET    /api/auth/addresses     [Auth]  # Voir adresses
DELETE /api/auth/addresses/:id [Auth]  # Supprimer adresse
```

### Products
```
GET    /api/products                   # Liste des produits
GET    /api/products/trending          # Produits tendance
GET    /api/products/:id               # Détails d'un produit
GET    /api/products/search?q=...      # Rechercher
GET    /api/categories                 # Catégories
POST   /api/products/:id/reviews [Auth]# Ajouter avis
```

### Orders
```
POST   /api/orders             [Auth]  # Créer commande
GET    /api/orders             [Auth]  # Mes commandes
GET    /api/orders/:id         [Auth]  # Détails commande
POST   /api/orders/:id/cancel  [Auth]  # Annuler commande
```

### Wishlist
```
POST   /api/wishlist           [Auth]  # Ajouter favori
GET    /api/wishlist           [Auth]  # Voir favoris
DELETE /api/wishlist/:id       [Auth]  # Supprimer favori
```

## 🔄 Flux de données

### Commande

```
Client                          Backend                    Services
   |                              |                           |
   |--POST /orders-------->       |                           |
   |                              |--Vérifier stock---------->|
   |                              |<--Stock OK               |
   |                              |--Créer commande          |
   |                              |--Créer PaymentIntent---->Stripe
   |                              |<--clientSecret           |
   |<--clientSecret-------        |                           |
   |                              |                           |
   |--POST /checkout------>       |                           |
   |                              |--Confirmer paiement------>Stripe
   |                              |<--Payment Success        |
   |                              |--Mettre à jour commande  |
   |                              |--Envoyer email---------->Email Service
   |<--Succès-----------          |                           |
```

## 💾 Modèles de données

### User
- Authentification et profil utilisateur
- Adresses de livraison/facturation
- Historique des commandes

### Product
- Informations produit
- Images et variations
- Avis clients
- Stock

### Order
- Commande avec articles
- Adresses
- Statuts (paiement, livraison)
- Paiements associés

### Payment
- Transactions Stripe/PayPal
- Remboursements
- Historique des paiements

## 🛡️ Sécurité

### Protections

1. **HTTPS obligatoire** en production
2. **JWT secrets** stockés en .env
3. **Rate limiting** sur les endpoints
4. **SQL Injection prevention** via Prisma
5. **XSS Protection** via Helmet
6. **CSRF Protection** via tokens
7. **Validation des données** côté serveur

### Headers de sécurité

```javascript
app.use(helmet()); // Ajoute X-Frame-Options, CSP, etc.
```

## ⚡ Performance

- **Caching** avec Redis/Node-Cache
- **Pagination** sur les listes
- **Compression Gzip**
- **Connection pooling** Prisma
- **Indexes** sur les recherches fréquentes

## 🐛 Gestion des erreurs

### Pattern de gestion

```javascript
class AppError extends Error {
  constructor(message, statusCode) {
    super(message);
    this.statusCode = statusCode;
  }
}

// Usage
throw new AppError('Resource not found', 404);
```

### Middleware d'erreur global

```javascript
app.use((err, req, res, next) => {
  res.status(err.statusCode).json({
    success: false,
    message: err.message,
  });
});
```

## 📈 Monitoring & Logging

### Logs

```javascript
const logger = require('./utils/logger');

logger.info('Info message');
logger.error('Error message');
logger.warn('Warning message');
```

### Fichiers de logs

```
logs/
├── combined.log   # Tous les logs
└── error.log      # Juste les erreurs
```

## 🔄 Intégrations

### Stripe
```javascript
const stripe = require('stripe')(env.STRIPE_SECRET_KEY);
const paymentIntent = await stripe.paymentIntents.create({
  amount: 2000, // en centimes
  currency: 'eur',
});
```

### Email (Nodemailer)
```javascript
await sendEmail(user.email, 'orderConfirmation', order);
```

### AWS S3 (optionnel)
```javascript
// Pour stocker les images produits
```

---

**La documentation API complète est dans /docs**
