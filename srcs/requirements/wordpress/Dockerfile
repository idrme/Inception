FROM debian:buster

RUN apt-get update -y

RUN apt-get install -y php7.3 php-fpm php-mysql wget php-mysqli

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
RUN chmod +x wp-cli.phar
RUN mv wp-cli.phar /usr/local/bin/wp

COPY ./conf/www.conf /etc/php/7.3/fpm/pool.d/

RUN mkdir -p /run/php

# deplacee le fichier script
COPY ./tools/script.sh /
RUN chmod +x /script.sh



CMD ["/script.sh"]