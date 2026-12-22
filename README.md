## MariaDB
mariadb is a fork of MySQL created by its founders after the buyout from Oracle. Same langage (SQL), protocol and port (3306).

[Install MariaDB](https://www.ionos.fr/digitalguide/hebergement/aspects-techniques/install-mysql-mariadb-installer-la-base-de-donnees-relationnelle/)

## Dockerfile
A common practice is to remove the list of packet usable from apt update thanks to this command :

```dockerfile
RUN rm -rf /var/lib/apt/lists/*
```

Not mandatorry but good practice if we want to keep our container as tidy as possible.

## NGINX

# Create a self-assigned certificate

```dockerfile
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
	-subj "/CN=gmach.42.fr" \
	-keyout /etc/ssl/private/nginx-selfsigned.key \
	-out /etc/ssl/certs/nginx-selfsigned.crt
```

- req -x509: indicate we want to create a self-signed cert
- nodes: skip passphrase option
- days 365: time a validity of the certificate
- newkey rsa:2048: generate a RSA key to sign the certificate that is 2048 bits long
- subj: name of site
- keyout: where the key go
- out: where the certificate go

# daemon off
NGINX Front

[Set-up NGINX from scratch](https://codingwithmanny.medium.com/configure-self-signed-ssl-for-nginx-docker-from-a-scratch-7c2bcd5478c6)
[Stackoverflow topic on how to set up ssl certificate for nginx in a container](https://stackoverflow.com/questions/51399883/adding-ssl-certs-to-nginx-docker-container)
[How To Install TLS/SSL on Docker Nginx Container with Let's Encrypt](https://dev.to/macelux/how-to-install-tlsssl-on-docker-nginx-container-with-lets-encrypt-34c5)
[How To Create a Self-Signed SSL Certificate for Nginx on Debian 10](https://www.digitalocean.com/community/tutorials/how-to-create-a-self-signed-ssl-certificate-for-nginx-on-debian-10)
