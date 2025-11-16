#!/bin/bash

mkdir -p /var/www/html
cd /var/www/html
chmod +w -R /var/www/html


cd /var/www/html

wp core download --path=/var/www/html --allow-root
wp config create --dbname=$SQL_DATABASE --dbuser=$SQL_USER --dbpass=$SQL_PASSWORD --dbhost=mariadb --dbcharset="utf8" --dbcollate="utf8_general_ci" --allow-root
wp core install --url=$DOMAIN_NAME --title="$WP_TITLE" --admin_user=$WP_ADMIN_USER --admin_password=$WP_ADMIN_PASSWORD --admin_email="example@example.com" --allow-root
wp user create $WP_USER $WP_EMAIL --role=author --user_pass=$WP_PASSWORD --allow-root


exec /usr/sbin/php-fpm7.3 -F