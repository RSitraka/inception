
COMPOSE_FILE= srcs/docker-compose.yml

up:
	mkdir -p ~/data/mariadb
	mkdir -p ~/data/wordpress
	docker compose -f $(COMPOSE_FILE) up -d --build

down:
	docker compose -f $(COMPOSE_FILE) down

re: down up

ps:
	docker compose -f $(COMPOSE_FILE) ps

clean:
	docker compose -f $(COMPOSE_FILE) down --rmi all --volumes --remove-orphans

fclean: clean
	docker volume prune -f
	sudo rm -fr ~/data

prune: 
	docker system prune -af --volumes