#!/bin/bash

sed -i 's|MYSQL_DATABASE|'$SQL_DATABASE'|g' /tmp/init.sql
sed -i 's|MYSQL_USER|'$SQL_USER'|g' /tmp/init.sql
sed -i 's|MYSQL_PASSWORD|'$SQL_PASSWORD'|g' /tmp/init.sql
sed -i 's|MYSQL_ROOT_PASSWORD|'$SQL_ROOT_PASSWORD'|g' /tmp/init.sql

if [ -d "/var/lib/mysql/$SQL_DATABASE" ]
then
  echo "La base de donnee existe deja."
  exec mysqld
else
  echo "installation de la db"
  mysql_install_db
  exec mysqld --init-file="/tmp/init.sql"
fi