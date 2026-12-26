#!/bin/bash
set -e

cd /var/www/html
DB_PASSWORD="$(cat /run/secrets/db_password)"

# 1. Wait for MariaDB: depends_on only waits for the container to start,
#    not for the database to be ready. Give up after 30 tries.
tries=0
until error="$(MYSQL_PWD="$DB_PASSWORD" mariadb -h mariadb -u "$MYSQL_USER" "$MYSQL_DATABASE" -e "SELECT 1" 2>&1)"; do
	tries=$((tries + 1))
	if [ "$tries" -ge 30 ]; then
		echo "Cannot connect to MariaDB: $error" >&2
		exit 1
	fi
	sleep 1
done

# 2. Each step is skipped if it was already done, because the files and the
#    database survive in the volumes when the container restarts.
if [ ! -f wp-includes/version.php ]; then
	wp core download --allow-root
fi

if [ ! -f wp-config.php ]; then
	wp config create --allow-root \
		--dbhost=mariadb \
		--dbname="$MYSQL_DATABASE" \
		--dbuser="$MYSQL_USER" \
		--dbpass="$DB_PASSWORD"
fi

# 3. TODO: install the site, only if `wp core is-installed --allow-root` fails.
#    a. wp core install: --url (https://$DOMAIN_NAME) --title --admin_user
#       --admin_password --admin_email --skip-email
#       https://developer.wordpress.org/cli/commands/core/install/
#    b. wp user create <login> <email>: --role=author --user_pass
#       https://developer.wordpress.org/cli/commands/user/create/
#    Passwords: /run/secrets/wp_admin_password and /run/secrets/wp_user_password
#    Other values: WP_ADMIN_USER, WP_ADMIN_EMAIL, WP_USER, WP_USER_EMAIL

# 4. The files were created by root, php-fpm runs as www-data.
chown -R www-data:www-data /var/www/html

# 5. exec replaces the script: php-fpm becomes PID 1 and receives docker stop.
exec php-fpm8.2 -F
