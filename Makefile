# GuardianAI-MCP Makefile

.PHONY: dev build test clean

dev:
	docker-compose -f infra/docker/docker-compose.yml up -d

build:
	docker-compose -f infra/docker/docker-compose.yml build

test:
	cd backend && python -m pytest
	cd ai && python -m pytest

clean:
	docker-compose -f infra/docker/docker-compose.yml down -v
