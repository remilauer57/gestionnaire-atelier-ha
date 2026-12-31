# Gestionnaire Atelier — Application Home Assistant

## Installation
1. Dans Home Assistant : **Paramètres → Applications → Magasin d'applications**.
2. Ouvrir le menu **⋮ → Dépôts** et ajouter :
   `https://github.com/remilauer57/gestionnaire-atelier-ha`
3. Actualiser le magasin, rechercher **Gestionnaire Atelier**, puis installer et démarrer.
4. Ouvrir l'application avec le bouton **Ouvrir l'interface web** ou à l'adresse
   `http://ADRESSE_IP_HOME_ASSISTANT:8000`.

## Données persistantes
La base SQLite et les photos sont enregistrées dans le dossier de configuration propre à cette application Home Assistant.

## Migration Windows
Ne pas supprimer l'installation Windows ni sa base SQLite avant validation. Arrêter l'application Home Assistant avant de transférer `atelier_v2.sqlite3` et le dossier `photos` depuis le dossier `data` Windows vers le dossier de configuration de l'application. Redémarrer ensuite l'application.
