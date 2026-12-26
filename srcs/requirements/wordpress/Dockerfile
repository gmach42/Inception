FROM debian:bookworm

RUN apt update \
	&& apt install -y php-fpm php-mysql php-curl php-gd php-mbstring php-xml mariadb-client curl \
	&& rm -rf /var/lib/apt/lists/*

RUN curl -fL -o /usr/local/bin/wp https://github.com/wp-cli/wp-cli/releases/download/v2.12.0/wp-cli-2.12.0.phar \
	&& chmod +x /usr/local/bin/wp \
	&& mkdir -p /run/php

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf
COPY tools/init.sh /usr/local/bin/init.sh
RUN chmod +x /usr/local/bin/init.sh

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT [ "/usr/local/bin/init.sh" ]
