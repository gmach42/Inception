#!/usr/bin/env bash
# TEMPORARY: run the project outside the VM (no sudo, no /etc/hosts, no port 443).
#
#   ./dev/dev.sh up        create missing config, build and start
#   ./dev/dev.sh down      stop (data is kept)
#   ./dev/dev.sh reset     stop and DELETE the dev database and site files
#   ./dev/dev.sh <args>    anything else goes to docker compose (logs -f, ps, exec...)
#
# Use another port with: DEV_PORT=9443 ./dev/dev.sh up
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
export DEV_PORT="${DEV_PORT:-8443}"

compose() {
	docker compose -p inception-dev \
		-f srcs/docker-compose.yml -f dev/docker-compose.dev.yml "$@"
}

# Create the git-ignored files if they are missing. Never overwrites anything.
init_config() {
	local name
	mkdir -p secrets
	for name in db_password db_root_password wp_admin_password wp_user_password; do
		if [ ! -s "secrets/$name.txt" ]; then
			head -c 16 /dev/urandom | od -An -tx1 | tr -d ' \n' > "secrets/$name.txt"
			echo "created secrets/$name.txt"
		fi
	done
	if [ ! -e srcs/.env ]; then
		cat > srcs/.env <<-EOF
			DOMAIN_NAME=gmach.42.fr
			MYSQL_DATABASE=wordpress
			MYSQL_USER=wpuser
			WP_ADMIN_USER=gmach
			WP_ADMIN_EMAIL=gmach@example.com
			WP_USER=visitor
			WP_USER_EMAIL=visitor@example.com
		EOF
		echo "created srcs/.env"
	fi
}

case "${1:-help}" in
	up)
		init_config
		if grep -qiE '^[[:space:]]*FROM[[:space:]]' srcs/requirements/wordpress/Dockerfile; then
			compose up -d --build
		else
			echo "wordpress/Dockerfile has no FROM yet: starting mariadb and nginx only"
			compose up -d --build --no-deps mariadb nginx
		fi
		echo "=> https://localhost:$DEV_PORT (accept the self-signed certificate)"
		;;
	reset)
		compose down -v
		;;
	help|-h|--help)
		sed -n '2,/^set /{/^#/s/^# \{0,1\}//p}' "dev/dev.sh"
		;;
	*)
		compose "$@"
		;;
esac
