# 📋 PRODUCTION CHECKLIST

Vérifiez chaque point avant de passer en production.

## 🔐 Sécurité

- [ ] Changer `JWT_SECRET` (générer une nouvelle clé complexe)
- [ ] Changer `STRIPE_SECRET_KEY` avec la clé production
- [ ] Changer `PAYPAL_CLIENT_ID` et `PAYPAL_CLIENT_SECRET`
- [ ] Configurer `PAYPAL_MODE` à "live" (au lieu de "sandbox")
- [ ] Générer un nouveau `SMTP_PASS` depuis Gmail/SendGrid
- [ ] Activer HTTPS sur le domaine (Let's Encrypt gratuit)
- [ ] Configurer les headers de sécurité (déjà dans Helmet)
- [ ] Activer CORS uniquement pour votre domaine

## 🌐 Configuration domaine

- [ ] Acheter un nom de domaine
- [ ] Configurer les DNS
- [ ] Configurer le certificat SSL/TLS
- [ ] Tester HTTPS: https://yourdomain.com
- [ ] Activer la redirection HTTP → HTTPS

## 📊 Base de données

- [ ] Créer une base PostgreSQL en production
- [ ] Configurer les sauvegardes automatiques
- [ ] Tester la restauration depuis une sauvegarde
- [ ] Optimiser les indexes pour les recherches
- [ ] Mettre à jour `DATABASE_URL` en production
- [ ] Implémenter un pool de connexions

## 🚀 Déploiement Frontend (Vercel)

- [ ] Connecter le repo GitHub
- [ ] Configurer les variables d'environnement
- [ ] Activer le "Preview Deployments"
- [ ] Configurer les domaines personnalisés
- [ ] Activer les "Edge Functions" pour les redirections

## 🖥️ Déploiement Backend (Railway/Render)

- [ ] Créer une base PostgreSQL en production
- [ ] Configurer les variables d'environnement
- [ ] Tester les migrations en prod
- [ ] Configurer les logs (Winston)
- [ ] Configurer les alertes en cas d'erreur

## 📧 Email

- [ ] Configurer le SMTP avec SendGrid/Gmail
- [ ] Tester les emails transactionnels
- [ ] Configurer les templates d'email
- [ ] Ajouter un favicon à tous les emails
- [ ] Configurer les adresses "From" et "Reply-To"

## 💳 Paiement (Stripe)

- [ ] Switcher de clés test aux clés production
- [ ] Tester un paiement complet en production
- [ ] Configurer les webhooks Stripe
- [ ] Tester les remboursements
- [ ] Configurer les taxes selon les zones
- [ ] Ajouter des codes promo de test

## 🔔 Notifications

- [ ] Google Analytics configuré
- [ ] Pixel Facebook configuré
- [ ] Sentry configuré pour les erreurs
- [ ] Slack notifications pour les commandes
- [ ] Alertes d'erreur 500

## 📱 Tests

- [ ] Tester tous les navigateurs (Chrome, Firefox, Safari, Edge)
- [ ] Tester sur mobile (iOS et Android)
- [ ] Tester le flux d'inscription complet
- [ ] Tester le flux d'achat complet
- [ ] Tester la recherche de produits
- [ ] Tester les filtres
- [ ] Tester les favoris
- [ ] Tester le panier (ajouter/supprimer)
- [ ] Tester la connexion/déconnexion

## ⚡ Performance

- [ ] Vérifier le score PageSpeed Google (>90)
- [ ] Vérifier les Core Web Vitals
- [ ] Compresser les images
- [ ] Activer le caching HTTP
- [ ] Configurer un CDN (Cloudflare)
- [ ] Minifier le CSS et JS
- [ ] Tester la compression Gzip

## 🔍 SEO

- [ ] Ajouter les meta descriptions
- [ ] Configurer le sitemap.xml
- [ ] Soumettre à Google Search Console
- [ ] Soumettre à Bing Webmaster Tools
- [ ] Vérifier les balises Open Graph
- [ ] Configurer robots.txt
- [ ] Tester avec Lighthouse

## 📊 Analytics

- [ ] Vérifier que Google Analytics fonctionne
- [ ] Vérifier que le pixel Facebook fonctionne
- [ ] Tester un événement de conversion
- [ ] Vérifier le suivi des événements
- [ ] Configurer les rapports

## 🛡️ Monitoring & Logs

- [ ] Configurer Sentry pour les erreurs
- [ ] Configurer DataDog/New Relic pour le monitoring
- [ ] Vérifier les logs d'erreur
- [ ] Configurer les alertes Slack
- [ ] Tester une alerte d'erreur

## 👥 Gestion d'équipe

- [ ] Créer des comptes admin
- [ ] Configurer les permissions
- [ ] Documenter les procédures
- [ ] Former l'équipe
- [ ] Créer un groupe Slack/Discord

## 🔄 CI/CD

- [ ] Configurer GitHub Actions/GitLab CI
- [ ] Configurer les tests automatiques
- [ ] Configurer le build automatique
- [ ] Configurer le déploiement automatique
- [ ] Tester le pipeline complet

## 📝 Documentation

- [ ] Documenter le processus de déploiement
- [ ] Documenter les variables d'environnement
- [ ] Créer un guide d'administration
- [ ] Créer un guide utilisateur
- [ ] Créer un plan de secours

## 💰 Coûts & Licensing

- [ ] Vérifier les frais de Stripe (2.9% + €0.30)
- [ ] Vérifier les frais de PayPal
- [ ] Vérifier les coûts d'hébergement
- [ ] Vérifier les coûts de la base de données
- [ ] Budgéter les services tiers

## 🚨 Plan d'urgence

- [ ] Backup quotidien de la base de données
- [ ] Plan de récupération en cas de piratage
- [ ] Process de rollback en cas de bug
- [ ] Numéro de support en cas de problème
- [ ] Assurance cyber

## ✅ Validation finale

- [ ] Tous les tests passent
- [ ] Aucune erreur 500 en logs
- [ ] Aucun secret dans le code
- [ ] Aucun accès par défaut activé
- [ ] Tous les liens fonctionnent
- [ ] Toutes les pages chargent correctement
- [ ] Tous les CTA sont visibles et cliquables

---

## 🎯 Lancement

Une fois tous les points vérifiés:

1. **Avertir l'équipe** de la date de lancement
2. **Faire un test de charge** sur le serveur
3. **Préparer un support** en cas de problème
4. **Planifier le lancement** pendant les heures creuses
5. **Monitorer activement** les 24 premières heures
6. **Collecter les retours** des utilisateurs

---

**Bonne chance pour votre lancement! 🚀**

*Cette checklist a été mise à jour: 2024*
