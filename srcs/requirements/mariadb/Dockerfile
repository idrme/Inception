FROM debian:buster

RUN apt-get update -y && apt-get upgrade -y && apt-get install mariadb-server mariadb-client -y
RUN mkdir -p /var/run/mysqld
RUN chown -R mysql:mysql /var/run/mysqld
RUN chown -R mysql:mysql /etc/mysql/

COPY    ./tools/script2.sh /tmp/
COPY    ./conf/init.sql /tmp/
COPY    ./conf/my.cnf /etc/mysql

RUN chown -R mysql:mysql /tmp/

RUN chmod +x /tmp/script2.sh

USER mysql

CMD ["/tmp/script2.sh"]
