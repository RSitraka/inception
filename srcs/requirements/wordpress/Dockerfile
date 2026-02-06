FROM debian:12

RUN apt-get update -y && apt-get -y upgrade && apt-get -y install wget vim && \
    apt-get install -y php8.2 php8.2-fpm php8.2-mysql mariadb-client 

RUN wget https://fr.wordpress.org/wordpress-6.8.2-fr_FR.tar.gz -P /var/www/ &&\
    cd /var/www/ && tar -xvf wordpress-6.8.2-fr_FR.tar.gz && rm wordpress-6.8.2-fr_FR.tar.gz && \
    chown -R www-data:www-data /var/www/wordpress

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp

COPY tools/wp_script.sh /usr/local/bin/

RUN chmod +x /usr/local/bin/wp_script.sh

RUN if [ -f /etc/php/8.2/fpm/pool.d/www.conf ]; then \
    sed -i 's|^listen = .*|listen = wordpress:9000|' /etc/php/8.2/fpm/pool.d/www.conf && \
    echo "clear_env = no" >> /etc/php/8.2/fpm/pool.d/www.conf; \
fi

WORKDIR /var/www/wordpress

ENTRYPOINT [ "/usr/local/bin/wp_script.sh" ]