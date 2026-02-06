#!/bin/bash

set -e

until mysqladmin ping -h"mariadb" -P"3306" --silent; do
    sleep 1
done

if [ ! -f "/var/www/wordpress/wp-config.php" ]; then
    wp config create --allow-root \
        --dbname=$MYSQL_DATABASE \
        --dbuser=$MYSQL_USER \
        --dbpass=$MYSQL_PASSWORD \
        --dbhost=mariadb:3306 \
        --path=/var/www/wordpress
fi

if ! wp core is-installed --path="/var/www/wordpress" --allow-root; then
    wp core install \
        --url="$URL_WP" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADM_USR" \
        --admin_password="$WP_ADM_PASS" \
        --admin_email="$WP_ADM_EMAIL" \
        --skip-email \
        --path="/var/www/wordpress" \
        --allow-root
fi

if ! wp user get "$WP_SECOND_USR" --path="/var/www/wordpress" --allow-root > /dev/null 2>&1; then
    wp user create "$WP_SECOND_USR" "$WP_SECOND_EMAIL" \
        --user_pass="$WP_SECOND_PASS" \
        --role=editor \
        --path="/var/www/wordpress" \
        --allow-root
fi

exec php-fpm8.2 -F