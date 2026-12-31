# Gestionnaire Atelier — Add-on Home Assistant

## Installation
1. Ajouter le dépôt `https://github.com/remilauer57/gestionnaire-atelier-ha` dans **Paramètres → Applications → Magasin d'applications → ⋮ → Dépôts**.
2. Actualiser le magasin, rechercher **Gestionnaire Atelier**, installer et démarrer.
3. Ouvrir `http://ADRESSE_IP_HOME_ASSISTANT:8000`.

## Données persistantes
L'add-on monte son dossier de configuration persistant sur `/config`. La base SQLite et les photos sont conservées dans ce dossier.

## Migration Windows
Ne pas supprimer l'installation Windows ni sa base SQLite avant validation. Arrêter l'add-on avant de transférer `atelier_v2.sqlite3` et le dossier `photos` depuis le dossier `data` Windows vers le dossier de configuration de l'add-on. Redémarrer ensuite l'add-on.
