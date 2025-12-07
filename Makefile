DOCKER_COMPOSE = docker compose

install: build start install-front

install-front:
	npm install
	npm run build

uninstall: clean kill
	$(DOCKER_COMPOSE) down

start:
	$(DOCKER_COMPOSE) up --detach --remove-orphans

kill:
	$(DOCKER_COMPOSE) kill

stop:
	$(DOCKER_COMPOSE) stop

restart: kill start

build:
	$(DOCKER_COMPOSE) build --pull

logs:
	$(DOCKER_COMPOSE) logs --follow $(s)

clean:
	$(DOCKER_COMPOSE) exec app rm -rf venv **/__pycache__ build **/*.egg-info node_modules

shell:
	$(DOCKER_COMPOSE) exec app bash

prettier:
	$(DOCKER_COMPOSE) exec app black .
