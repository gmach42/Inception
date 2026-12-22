FROM debian:bookworm

RUN apt update && apt install -y nginx openssl
RUN apt install -y vim curl
RUN rm -rf /var/lib/apt/lists/* /etc/nginx/sites-enabled/default

RUN mkdir -p /etc/nginx/ssl \
	&& openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
	-subj "/CN=gmach.42.fr" \
	-keyout /etc/nginx/ssl/inception.key \
	-out /etc/nginx/ssl/inception.crt

COPY conf/nginx.conf /etc/nginx/conf.d/inception.conf

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]
