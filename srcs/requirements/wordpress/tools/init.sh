#!/bin/bash
set -e

DB_PASSWORD=$(cat /run/secrets/db_password)
ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
USER_PASSWORD=$(cat /run/secrets/wp_user_password)

for i in {1..30}; do
	mariadb -h mariadb -u "$MYSQL_USER" -p"$DB_PASSWORD" -e "SELECT 1" &> /dev/null && break
	sleep 1
done

if ! wp core is-installed --allow-root 2> /dev/null; then
	wp core download --force --allow-root
	wp config create --force --allow-root \
		--dbhost=mariadb \
		--dbname="$MYSQL_DATABASE" \
		--dbuser="$MYSQL_USER" \
		--dbpass="$DB_PASSWORD"
	wp core install --skip-email --allow-root \
		--url="https://$DOMAIN_NAME" \
		--title="Inception" \
		--admin_user="$WP_ADMIN_USER" \
		--admin_password="$ADMIN_PASSWORD" \
		--admin_email="$WP_ADMIN_EMAIL"
	wp user create "$WP_USER" "$WP_USER_EMAIL" --allow-root \
		--role=author \
		--user_pass="$USER_PASSWORD"
	chown -R www-data:www-data /var/www/html
fi

exec php-fpm8.2 -F
