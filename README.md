# KinShelf — Docker

Ce repo contient la configuration Docker pour faire tourner l'application KinShelf en local ou en production.

## Repositories

| Partie | Repository |
|---|---|
| Docker | [kinshelf-back](https://github.com/JGifapme/KinShelf-Docker) |
| 🖥️ Back-end | [kinshelf-back](https://github.com/JGifapme/KinShelf) |
| 🎨 Front-end | [kinshelf-front](https://github.com/JGifapme/KinShelf-Front) |

## Prérequis

- [Docker Desktop](https://www.docker.com/products/docker-desktop) installé et lancé
- [Git](https://git-scm.com/)

## Structure attendue

Après installation, la structure dois ressembler à :

```
kinshelf-docker/
  ├── docker-compose.yml
  ├── .env                  ← à créer (copie de .env.example avec tes valeurs)
  ├── .env.example
  ├── mysql/
  │   ├── init.sql          ← création des tables
  │   └── seed.sql          ← données de test
  ├── back/                 ← repo kinshelf-back (cloné)
  └── front/                ← repo kinshelf-front (cloné)
```

## Installation

### 1. Cloner ce repo et les deux autres (front et back) dans les sous-dossiers

```bash
git clone https://github.com/JGifapme/KinShelf-Docker
cd kinshelf-docker

git clone https://github.com/JGifapme/KinShelf back
git clone https://github.com/JGifapme/KinShelf-Front front
```

### 2. Configurer les variables d'environnement

```bash
cp .env.example .env
```

Édite le fichier `.env` et remplis les valeurs :

```env
MYSQL_ROOT_PASSWORD=        # mot de passe root MySQL
MYSQL_DATABASE=kinshelf
MYSQL_USER=                 # nom d'utilisateur de l'app
MYSQL_PASSWORD=             # mot de passe de l'app
JWT_SECRET=                 # clé secrète JWT (min. 32 caractères)
```

### 3. Lancer l'application

```bash
docker compose up --build
```

Le premier démarrage prend quelques minutes — Docker build les images et initialise la base de données.

## Accès

| Service | URL |
|---|---|
| Application | http://localhost |
| API Spring Boot | http://localhost:8080 |
| Base de données | localhost:3306 |

## Commandes utiles

```bash
# Démarrer en arrière-plan
docker compose up -d

# Voir les logs d'un service
docker compose logs back
docker compose logs mysql
docker compose logs front

# Redémarrer un service après modification du code
docker compose up --build back
docker compose up --build front

# Arrêter
docker compose down

# Arrêter ET repartir d'une base de données vide
docker compose down -v
```

## Se connecter à la base de données

Avec [DBeaver](https://dbeaver.io/) ou tout autre client MySQL :

| Champ | Valeur |
|---|---|
| Host | localhost |
| Port | 3306 |
| Database | kinshelf |
| User | valeur de `MYSQL_USER` dans `.env` |
| Password | valeur de `MYSQL_PASSWORD` dans `.env` |

Ou depuis le terminal :

```bash
docker exec -it mysql mysql -u <MYSQL_USER> -p<MYSQL_PASSWORD> kinshelf
```

## Stack technique

| Couche | Technologie |
|---|---|
| Back-end | Java 21 / Spring Boot |
| Front-end | Vue.js 3 / Vite / TypeScript |
| Base de données | MySQL 8 |
| Serveur web | nginx |
| Conteneurisation | Docker / Docker Compose |
