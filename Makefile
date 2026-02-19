.PHONY: help up down build logs restart clean test

help: ## Affiche cette aide
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

# Docker Commands
up: ## Lance tous les services avec docker-compose
	docker-compose up -d

down: ## Arrête tous les services
	docker-compose down

build: ## Reconstruit les images Docker
	docker-compose build --no-cache

logs: ## Affiche les logs de tous les services
	docker-compose logs -f

logs-app: ## Affiche uniquement les logs de l'app
	docker-compose logs -f app

restart: ## Redémarre tous les services
	docker-compose restart

clean: ## Nettoie tout (containers, volumes, images)
	docker-compose down -v
	docker system prune -af

# Development
dev: ## Lance l'app en mode développement local
	cd app && npm run start:dev

test: ## Lance les tests
	cd app && npm test

test-e2e: ## Lance les tests e2e
	cd app && npm run test:e2e

install: ## Installe les dépendances
	cd app && npm install

# Database
db-shell: ## Ouvre un shell PostgreSQL
	docker exec -it cloud-native-postgres psql -U nestjs -d cloud_native_db

db-backup: ## Sauvegarde la base de données
	docker exec cloud-native-postgres pg_dump -U nestjs cloud_native_db > backup_$$(date +%Y%m%d_%H%M%S).sql

# Monitoring (pour plus tard)
monitoring-up: ## Lance la stack de monitoring (Prometheus, Grafana, Loki)
	@echo "TODO: Implémenter la stack de monitoring"

# Kubernetes (pour plus tard)
k8s-deploy: ## Déploie sur Kubernetes
	@echo "TODO: Implémenter le déploiement Kubernetes"