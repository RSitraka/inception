FROM debian:12 

RUN apt-get update && apt-get upgrade -y && apt-get install -y openssl nginx &&\ 
    mkdir -p /etc/nginx/ssl && \
    openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt -keyout /etc/nginx/ssl/inception.key -subj "/C=MG/ST=Madagascar/L=Antananarivo/O=42/OU=42/CN=srakotoa.42.fr/UID=srakotoa"

COPY conf/nginx.conf /etc/nginx/nginx.conf

RUN chmod 755 /var/www/html

RUN chown -R www-data:www-data /var/www/html

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]