FROM debian:bookworm

# php-fpm runs WordPress, php-mysql talks to MariaDB, the other php-* packages
# are extensions WordPress uses. mariadb-client is used by init.sh.
RUN apt update \
	&& apt install -y --no-install-recommends \
		php-fpm php-mysql php-curl php-gd php-intl php-mbstring php-xml php-zip \
		mariadb-client curl ca-certificates \
	&& rm -rf /var/lib/apt/lists/*

# WP-CLI: installs and configures WordPress from the command line.
# The version is pinned so that every build gives the same result.
RUN curl -fsSL -o /usr/local/bin/wp \
		https://github.com/wp-cli/wp-cli/releases/download/v2.12.0/wp-cli-2.12.0.phar \
	&& chmod +x /usr/local/bin/wp

# php-fpm needs this directory for its PID file.
RUN mkdir -p /run/php

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf
COPY tools/init.sh /usr/local/bin/init.sh
RUN chmod +x /usr/local/bin/init.sh

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT [ "/usr/local/bin/init.sh" ]
