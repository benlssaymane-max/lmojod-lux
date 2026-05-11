# Fichier d'exécution des migrations

## Migration Prisma

Pour initialiser la base de données :

```bash
cd backend
npx prisma migrate dev --name init
```

## Structure de la base de données

### Utilisateurs
```prisma
- id
- email (unique)
- password (hashé)
- firstName, lastName
- phone, avatar
- role (ADMIN, VENDOR, CUSTOMER)
- isEmailVerified, isActive
- newsletter (préférences)
- lastLoginAt (timestamp)
```

### Produits
```prisma
- id
- name, slug (unique)
- description
- price, costPrice, discountPrice
- stock, sku (unique)
- categoryId (relation)
- images[]
- status (DRAFT, ACTIVE, ARCHIVED)
- rating (moyenne des avis)
- isFeatured
- tags[]
```

### Commandes
```prisma
- id
- orderNumber (unique)
- userId
- items[] (OrderItem)
- totalAmount, subtotal
- taxAmount, shippingCost, discountAmount
- currency
- status (PENDING, CONFIRMED, SHIPPED, DELIVERED, CANCELLED)
- paymentStatus, shippingStatus
- couponId (relation)
```

### Paiements
```prisma
- id
- orderId
- userId
- method (STRIPE, PAYPAL, BANK_TRANSFER, CASH_ON_DELIVERY)
- amount, currency
- status (PENDING, COMPLETED, FAILED, REFUNDED)
- transactionId, stripeIntentId
```

### Favoris & Avis
```prisma
WishlistItem:
- id
- userId, productId
- createdAt

Review:
- id
- productId, userId
- rating (1-5), title, comment
- verified, helpful (count)
```

## Seed de données (optionnel)

Pour remplir la base avec des données de test :

```bash
npm run seed
```

## Prisma Studio

Pour naviguer dans la base de données visuellement :

```bash
npx prisma studio
```

Accédez à : http://localhost:5555

## Reset complet (⚠️ DATA LOSS)

Pour réinitialiser la base de données complètement :

```bash
npx prisma migrate reset
```

---

**Consultez Prisma docs: https://www.prisma.io/docs/reference/api-reference/prisma-migrate**
