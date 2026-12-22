FROM debian:bookworm

RUN apt update \
	&& apt install mariadb-server -y \
RUN apt install vim -y && apt install curl -y
RUN rm -rf /var/lib/apt/lists/* /var/lib/mysql/*

COPY tools/init.sh /usr/local/bin/init.sh
RUN chmod +x /usr/local/bin/init.sh

EXPOSE 3306

ENTRYPOINT [ "/usr/local/bin/init.sh" ]
