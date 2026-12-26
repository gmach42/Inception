# Planning Inception

Base : une demi-journée par date. Si une étape déborde, décaler la suite et garder l'ordre.
Les bonus ne sont évalués que si la partie obligatoire est parfaite : ils viennent donc après.

| Date | Étape |
|---|---|
| Dim. 27/12 | 1. Finir WordPress |
| Lun. 28/12 | 2. Relier nginx à PHP |
| Mar. 29/12 | 3. Tester la partie obligatoire |
| Mer. 30/12 | 4. Documentation |
| Sam. 02/01 | 5. Bonus : Redis et Adminer |
| Dim. 03/01 | 6. Bonus : site statique et FTP |
| Lun. 04/01 | 7. Bonus : service au choix, puis doc des bonus |
| Mar. 05/01 | 8. Validation dans la VM |
| Mer. 06/01 | 9. Préparation de la soutenance |

## Déjà fait

- [x] MariaDB : image, configuration, création de la base et de l'utilisateur
- [x] nginx : image, certificat, TLS 1.2 et 1.3
- [x] docker-compose : réseau, volumes, secrets, redémarrage automatique
- [x] Environnement de travail hors VM (`dev/`)
- [x] WordPress : Dockerfile, `www.conf` et début de `init.sh`

## Partie obligatoire

### 1. Finir WordPress

- [ ] Relire le Dockerfile, `www.conf` et `init.sh` jusqu'à savoir expliquer chaque ligne
- [x] `init.sh` : installer le site avec `wp core install`, seulement s'il ne l'est pas déjà
- [x] `init.sh` : créer le second utilisateur avec `wp user create`
- [ ] Vérifier que le login administrateur ne contient pas « admin »

**Fini quand** `./dev/dev.sh exec wordpress wp user list --allow-root` affiche les deux utilisateurs.

### 2. Relier nginx à PHP

- [x] Activer `location /` avec `try_files`
- [x] Ajouter `location ~ \.php$` : `fastcgi_params`, `SCRIPT_FILENAME`, `fastcgi_pass wordpress:9000`

**Fini quand** le site et `/wp-admin` s'ouvrent sur https://localhost:8443.

### 3. Tester la partie obligatoire

- [ ] Se connecter avec les deux comptes
- [ ] Publier un commentaire et modifier une page
- [ ] `./dev/dev.sh down` puis `up` : les modifications sont toujours là
- [ ] `./dev/dev.sh reset` puis `up` : le site se réinstalle seul (efface les données de dev)
- [ ] Aucune erreur dans `./dev/dev.sh logs`
- [ ] Poser un tag git `mandatory` avant de commencer les bonus

### 4. Documentation

- [ ] `README.md` en anglais : ligne d'introduction 42, description, instructions, ressources, usage de l'IA
- [ ] `README.md` : VM / Docker, secrets / variables d'environnement, réseau Docker / host, volumes / bind mounts
- [ ] `USER_DOC.md` : démarrer, arrêter, accéder au site et à l'administration, identifiants, vérifier les services
- [ ] `DEV_DOC.md` : installation depuis zéro, commandes utiles, emplacement des données

## Bonus

Un Dockerfile et un conteneur par service, dans `srcs/requirements/bonus/<service>/`.
Travailler sur une branche `bonus` pour garder `main` stable.

### 5. Redis et Adminer

- [ ] Redis : conteneur, extension `php-redis`, plugin `redis-cache` activé par WP-CLI
- [ ] Vérifier avec `wp redis status` que le cache est connecté
- [ ] Adminer : conteneur PHP avec le fichier Adminer, accessible depuis le navigateur
- [ ] Se connecter à la base depuis Adminer

### 6. Site statique et FTP

- [ ] Site statique : une page simple, dans n'importe quel langage sauf PHP
- [ ] FTP : serveur `vsftpd` relié au volume de WordPress
- [ ] FTP : mot de passe dans `secrets/`, plage de ports passifs fixée et publiée
- [ ] Hors VM, publier le FTP sur un port supérieur à 1024 (ajout dans `dev/`)
- [ ] Déposer un fichier en FTP et le retrouver dans le volume

### 7. Service au choix

- [ ] Choisir un service utile et facile à justifier (exemple : sauvegarde régulière de la base)
- [ ] Le mettre en place
- [ ] Ajouter tous les bonus à la documentation

## Rendu

### 8. Validation dans la VM

- [ ] Fusionner la branche `bonus` seulement si tout fonctionne
- [ ] Supprimer l'environnement temporaire : `git rm -r dev`
- [ ] Cloner le dépôt dans un dossier neuf, recréer `srcs/.env` et `secrets/`, lancer `make`
- [ ] `https://gmach.42.fr` affiche le site, `http://gmach.42.fr` ne répond pas
- [ ] TLS 1.2 et 1.3 acceptés, versions plus anciennes refusées
- [ ] Les données sont dans `/home/gmach/data`
- [ ] Après un redémarrage de la VM, le site et ses modifications sont toujours là
- [ ] Aucun mot de passe dans le dépôt ni dans l'historique git

### 9. Préparation de la soutenance

- [ ] Image et conteneur, Docker et VM, rôle de docker compose
- [ ] PID 1, `exec`, `daemon off`, `php-fpm -F`
- [ ] Ce qui se passe au build et ce qui se passe au démarrage
- [ ] Trajet d'une requête : navigateur, nginx, php-fpm, MariaDB
- [ ] Réseau Docker, volumes nommés et option `o: bind`, secrets
- [ ] S'entraîner à modifier un service (un port, par exemple), rebuild et relancer
