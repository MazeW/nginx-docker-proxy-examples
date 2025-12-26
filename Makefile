# Detect which docker compose command to use
DOCKER_COMPOSE := $(shell docker compose version > /dev/null 2>&1 && echo "docker compose" || echo "docker-compose")

.PHONY: help init up down restart logs clean

help:
	@echo "Available commands:"
	@echo "  make init     - Initialize environment (create network, copy .env if needed)"
	@echo "  make up       - Start all services"
	@echo "  make down     - Stop all services"
	@echo "  make restart  - Restart all services"
	@echo "  make logs     - Show logs from all services"
	@echo "  make clean    - Remove all containers, volumes, and network"

init:
	@echo "Initializing environment..."
	@if [ ! -f .env ]; then cp .env.example .env; echo "Created .env file - please edit it with your settings"; exit 1; fi
	@docker network inspect proxy-network >/dev/null 2>&1 || docker network create proxy-network
	@echo "Environment initialized successfully!"

up: init
	@echo "Starting all services..."
	$(DOCKER_COMPOSE) up -d
	@echo "Services started successfully!"

down:
	@echo "Stopping all services..."
	$(DOCKER_COMPOSE) down
	@echo "Services stopped!"

restart: down up

logs:
	$(DOCKER_COMPOSE) logs -f

clean:
	@echo "Cleaning up everything..."
	$(DOCKER_COMPOSE) down -v
	docker network rm proxy-network 2>/dev/null || true
	@echo "Cleanup complete!"
