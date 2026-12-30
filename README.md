# Easevent — application

Application Easevent pour Android, iOS et le web : organiser un événement de bout en bout
(invitations, billets, paiements, messagerie, mini-site généré par IA).

Marché visé : Europe, lancement en France.

- API : dépôt [Easevent-_backend](https://github.com/dosy237/Easevent-_backend)
- Ce qu'il reste à faire avant la mise en ligne : [TODO.md du backend](https://github.com/dosy237/Easevent-_backend/blob/main/TODO.md)
- Documentation du projet : [dossier docs du backend](https://github.com/dosy237/Easevent-_backend/tree/main/docs)

## Démarrage rapide

L'API doit tourner sur <http://localhost:8003> (voir le dépôt backend).

### Version web dans Docker

```bash
docker compose up --build
```

L'application s'ouvre sur <http://localhost:8080>.

L'adresse de l'API est figée à la construction. Pour en changer :

```bash
EXPO_PUBLIC_API_URL=https://mon-api.example docker compose up --build
```

### Développement avec Expo

Il faut Node.js 20 ou plus.

```bash
npm install --legacy-peer-deps
echo "EXPO_PUBLIC_API_URL=http://localhost:8003" > .env.local
npx expo start
```

Puis `w` pour le web, `a` pour un émulateur Android, ou l'application Expo Go sur un téléphone.

Sur un téléphone, `localhost` désigne le téléphone : mettre l'adresse de la machine sur le
réseau local dans `EXPO_PUBLIC_API_URL`, et lancer le backend avec `DEV_API_BIND=0.0.0.0`.

## Commandes

| Commande | Effet |
| --- | --- |
| `npm start` | Serveur de développement Expo |
| `npm run web` | Version web en développement |
| `npm run android` / `npm run ios` | Ouvre sur un émulateur |
| `npm run check` | Vérifie les versions des paquets et la construction Android |
| `npm run build:apk` | APK Android de test, par EAS |
| `npm run build:aab` | Bundle Android pour le Play Store, par EAS |

## Technique

| Élément | Choix |
| --- | --- |
| Cadre | Expo 54, React Native 0.81, React 19 |
| Langage | JavaScript |
| Navigation | React Navigation 7 (onglets et piles) |
| Appels à l'API | axios, renouvellement automatique du jeton |
| Session | `expo-secure-store` sur mobile, `localStorage` sur le web |
| Temps réel | WebSocket, avec repli sur une interrogation périodique |
| Construction mobile | EAS |

## Organisation du code

| Dossier | Rôle |
| --- | --- |
| `App.js` | Navigation, liens profonds, démarrage |
| `screens/` | Un fichier par écran |
| `components/` | Composants partagés : interface, mini-site, cartes, billets |
| `services/` | Appels à l'API, un fichier par domaine |
| `context/` | État global : session, badge des billets |
| `utils/` | Formats, devises, fuseaux horaires, plans |
| `constants/theme.js` | Couleurs et styles communs |
| `config.js` | Adresse de l'API |
| `docker/` | Configuration nginx de la version web |

## Configuration

| Variable | Rôle |
| --- | --- |
| `EXPO_PUBLIC_API_URL` | Adresse de l'API. Fixée par profil dans `eas.json` pour les constructions mobiles. |
| `GOOGLE_SERVICES_JSON` | Fichier Firebase pour les notifications push Android (variable de type fichier sur EAS) |

Tout ce qui commence par `EXPO_PUBLIC_` est lisible dans l'application : ne jamais y mettre de secret.

En local, `google-services.json` se dépose à la racine. Il n'est pas versionné. Sans lui,
l'application fonctionne sans notifications push.

## Liens ouverts dans l'application

| Lien | Écran |
| --- | --- |
| `https://<domaine>/i/<jeton>` | Invitation |
| `https://<domaine>/e/<id>` | Événement |
| `easevent://` | Schéma interne |

Le domaine est déclaré dans `app.json` (`associatedDomains`, `intentFilters`).

## Limites connues

- Aucun test et aucun outil d'analyse du code.
- `build.sh` (ancien déploiement web) réécrit `config.js` sans `ASSETS_BASE` : utiliser le `Dockerfile`.
- Français uniquement, pas de système de traduction.
- Notifications push inactives tant que `extra.eas.projectId` manque dans `app.json`.

Le détail et la suite sont dans le TODO du backend.
