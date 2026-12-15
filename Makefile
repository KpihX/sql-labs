-include .env
export

COMPOSE := docker compose 
DB_SERVICE := db 

.PHONY: up down logs shell psql

up:
	$(COMPOSE) up -d 

down:
	$(COMPOSE) down

logs:
	$(COMPOSE) logs -f 

shell:
	$(COMPOSE) exec $(DB_SERVICE) bash

psql:
	$(COMPOSE) exec $(DB_SERVICE) sh -c "psql -U $(POSTGRES_USER) -d $(POSTGRES_DB)"  
