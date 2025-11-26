# Projet docker pour wordpress
dans mon entreprise le besoin est de pouvoir mettre en place un serveur wordpress sur n'importe quel poste

le projet ce compose des fichiers suivants :
- .env
- Dockerfile
- docker-compose.yml
- readme.md
- d'un dossier data 

## le fichier .env
il est composé des variables suivantes :
- COMPOSE_PROJECT_NAME : le nom du projet
- MYSQL_ROOT_PASSWORD : le mot de passe de root de la base de données
- MYSQL_DATABASE : le nom de la base de données
- MYSQL_USER : le nom de l'utilisateur de la base de données
- MYSQL_PASSWORD : le mot de passe de l'utilisateur de la base de données
- WORDPRESS_PORT : le port sur lequel le serveur wordpress sera accessible
- WORDPRESS_DB_SSL : le ssl de la base de données
- WORDPRESS_TABLE_PREFIX : le prefix de la table de la base de données

## le fichier Dockerfile
il est composé des instructions suivantes :
- FROM wordpress:php8.2-apache
- Active les modules Apache nécessaires
- Redémarre Apache
- CMD ["apache2-foreground"]

## le fichier docker-compose.yml
il est composé des services suivants :
- db : la base de données
- wordpress : le serveur wordpress
- wpcli : le serveur wpcli
- phpmyadmin : le serveur phpmyadmin

## le dossier data
il est composé des dossiers suivants :
- db : la base de données
- uploads : les uploads de wordpress

## pour lancer le projet
il faut se positionner dans le dossier du projet et lancer la commande suivante :
```
docker-compose up -d
```

## pour arreter le projet
```
docker-compose down
```
