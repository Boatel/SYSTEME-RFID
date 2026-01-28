# Système de Contrôle d'Accès Intelligent (IoT & RFID)

> Projet de semestre (UE IF3) - UTBM

Ce projet implémente une solution complète de sécurisation d'accès physique. Il orchestre la communication entre des capteurs IoT (Lecteurs RFID, Digicodes) et une interface d'administration centralisée, permettant la gestion des utilisateurs et la surveillance des accès en temps réel.

![Node-RED](https://img.shields.io/badge/Orchestration-Node--RED-red?style=for-the-badge&logo=node-red)
![MySQL](https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql)
![MQTT](https://img.shields.io/badge/Protocol-MQTT-orange?style=for-the-badge&logo=mqtt)

## Fonctionnalités Principales

### 1. Contrôle d'Accès & Sécurité
* **Double Authentification :** Support de badges RFID et authentification par code PIN sécurisé.
* **Gestion du matériel :** Pilotage de gâches électriques (Simulation porte) et feedback visuel via bandeau LED pilotable.

### 2. Interface d'Administration (Dashboard)
* **Design Avancé :** Interface responsive avec injection CSS (Glassmorphism).
* **Gestion Utilisateurs (CRUD) :** Ajout, modification et suppression des droits d'accès en temps réel.
* **Monitoring :**
    * Journal des logs d'accès (Entrées/Sorties/Refus).
    * Graphiques statistiques d'affluence.

## 🛠️ Architecture Technique

* **Orchestrateur :** Node-RED (Logique métier, API, et Serveur Web).
* **Communication :** Protocole **MQTT** pour les échanges asynchrones avec les microcontrôleurs (Arduino/ESP).
* **Base de Données :** **MySQL** pour la persistance des utilisateurs et l'historique des logs.

## Installation & Démarrage

Ce projet nécessite un environnement Node-RED et un serveur MySQL.

1.  **Base de données :**
    * Exécuter le script `database.sql` fourni dans ce dépôt pour générer la structure (Tables `utilisateurs` et `logs_acces`).
2.  **Node-RED :**
    * Importer le fichier `flows.json`.
    * Configurer le nœud de connexion MySQL avec vos identifiants locaux.
    * Configurer le broker MQTT.
3.  **Déploiement :**
    * Cliquer sur "Deploy".
    * Accéder à l'interface via `http://localhost:1880/ui`.
  
## Note sur le Design (CSS)

Le fichier `flows.json` inclut un nœud **"Node-Red Dashboard Custom CSS"** pour appliquer un thème *Glassmorphism* et rendre l'interface responsive.

⚠️ **Dépannage :** Si vous rencontrez des problèmes d'affichage (écran gris ou éléments illisibles) lors de l'importation :
1. Localisez le nœud bleu clair nommé `Node-Red Dashboard Custom CSS`.
2. Désactivez-le ou supprimez-le.
3. Redéployez le flux pour revenir au thème Node-RED par défaut.

---
*Réalisé par Bilel HENNI (Logique Node-RED, SQL & Dashboard) - 2025*
*Projet de groupe incluant une partie Hardware (Arduino) et maquettage non présente dans ce dépôt.*
