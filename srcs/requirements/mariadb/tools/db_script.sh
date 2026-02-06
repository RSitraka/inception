#!/bin/bash
mysqld_safe &

while [ ! -S /run/mysqld/mysqld.sock ]; do
    sleep 10
done

mysql -uroot -p${MY_SQL_ROOT_PASSWORD} <<-EOSQL
    ALTER USER 'root'@'localhost' IDENTIFIED BY '${MY_SQL_ROOT_PASSWORD}';
    CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
    CREATE USER IF NOT EXISTS \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
    GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
    FLUSH PRIVILEGES;
EOSQL

mysqladmin -u root -p${MY_SQL_ROOT_PASSWORD} shutdown

exec mysqld_safe