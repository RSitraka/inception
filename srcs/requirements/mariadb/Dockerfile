FROM debian:12

RUN apt-get update -y && apt-get upgrade -y && apt-get install mariadb-server -y 

COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/db_script.sh /usr/local/bin/db_script.sh

RUN chmod +x /usr/local/bin/db_script.sh

ENTRYPOINT [ "/usr/local/bin/db_script.sh" ]
