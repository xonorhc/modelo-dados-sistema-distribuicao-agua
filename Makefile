SHELL := /usr/bin/env bash

COMPOSE ?= docker compose
COMPOSE_FILE ?= compose.yaml

-include Makefile.local

COMPOSE_CMD = $(COMPOSE) -f $(COMPOSE_FILE)
COMPOSE_RUN = $(COMPOSE_CMD) run --rm

SERVICE ?= db
DATA_DIR ?= ./pgdata

build:
	$(COMPOSE_CMD) build --no-cache

up:
	$(COMPOSE_CMD) up -d db

down:
	$(COMPOSE_CMD) down

restart:
	$(COMPOSE_CMD) restart

ps:
	$(COMPOSE_CMD) ps

logs:
	$(COMPOSE_CMD) logs -f db

psql:
	$(COMPOSE_CMD) exec $(SERVICE) psql -U $$DB_USER -d $$DB_NAME

reset:
	$(COMPOSE_CMD) down -v
	sudo rm -rf $(DATA_DIR)
	$(COMPOSE_CMD) up -d db
