URI Ingress pour K8s : http://myapi.nestjs.local/api

Documentation/roadmap générée par IA ci dessous (Les phases d'apprentissage ne sont pas dans l'ordre réelle)

Informations : 

- Le projet partie nest et postgres ont été générée par IA
- Le but étant d'apprendre la partie Devops/cloud principalement, la partie déjà maitrisée coté API à été réduite au strict minimum fonctionnel pour permettre d'avoir une base pour les déploiements

# Cloud Native Project - Learning DevOps 🚀

Projet d'apprentissage DevOps avec une stack cloud-native complète : Docker, Kubernetes, Terraform, CI/CD, et observabilité.

## 🛠 Stack Technologique

### Backend

- **NestJS** - Framework Node.js pour API REST
- **PostgreSQL** - Base de données relationnelle
- **TypeORM/Prisma** - ORM (à implémenter)

### DevOps & Infrastructure

- **Docker** - Containerisation
- **Kubernetes** - Orchestration (Kind en local) (GKE sur GCP)
- **Terraform** - Infrastructure as Code
- **GitHub Actions** - CI/CD
- **ArgoCD** - GitOps (à venir)

### Observabilité

- **Prometheus** - Métriques
- **Grafana** - Visualisation
- **Loki** - Logs centralisés
- **OpenTelemetry** - Traces distribuées

## 🚀 Quick Start

### Prérequis

- Docker & Docker Compose
- Node.js 20+
- Make (optionnel)

### Lancer le projet

```bash
# Clone le projet
git clone <your-repo>
cd cloud-native-project

# Copier les variables d'environnement
cp .env.example .env

# Lancer avec Docker Compose
make up
# ou
docker-compose up -d

# Vérifier que tout fonctionne
curl http://localhost:3000/health
```

### URLs disponibles

- **API NestJS** : http://localhost:3000
- **Adminer** (DB UI) : http://localhost:8080
- **PostgreSQL** : localhost:5432

## 📝 Commandes Utiles

```bash
# Docker
make up          # Lancer tous les services
make down        # Arrêter tous les services
make logs        # Voir les logs
make restart     # Redémarrer
make clean       # Tout nettoyer

# Development
make dev         # Mode dev local (sans Docker)
make test        # Lancer les tests
make db-shell    # Accès shell PostgreSQL

# Voir toutes les commandes
make help
```

## 📚 Parcours d'Apprentissage

### ✅ Phase 1 : Docker (Complété)

- [x] Dockerfile multi-stage pour production
- [x] Dockerfile.dev pour développement
- [x] Docker Compose avec PostgreSQL
- [x] Health checks
- [x] Volumes pour hot-reload

### 🔄 Phase 2 : Application NestJS (En cours)

- [x] Projet NestJS initialisé
- [x] Endpoints health/ready
- [x] CRUD API (users, posts)
- [x] Connexion PostgreSQL avec TypeORM
- [x] Validation DTOs
- [ ] Tests unitaires et e2e
- [ ] Swagger documentation

### 📋 Phase 3 : Terraform + GCP

- [ ] Setup projet GCP
- [ ] VPC avec Terraform
- [ ] Cloud SQL (PostgreSQL)
- [ ] GCS bucket pour Terraform state
- [ ] Container Registry

### ☸️ Phase 4 : Kubernetes Local

- [ ] Installation Minikube/Kind
- [ ] Manifests K8s (Deployment, Service, ConfigMap, Secret)
- [ ] Ingress NGINX
- [ ] Helm Chart
- [ ] Horizontal Pod Autoscaler

### 📊 Phase 5 : Observabilité

- [ ] Prometheus pour métriques
- [ ] Grafana dashboards
- [ ] Loki pour logs
- [ ] OpenTelemetry dans NestJS
- [ ] Alerting rules

### 🔄 Phase 6 : CI/CD

- [ ] GitHub Actions pipeline
- [ ] Tests automatisés
- [ ] Build et push Docker images
- [ ] Security scanning (Trivy)
- [ ] ArgoCD pour GitOps

### ☁️ Phase 7 : Production sur GKE

- [ ] Provision GKE avec Terraform
- [ ] Migration de l'app vers GKE
- [ ] Cloud Load Balancer
- [ ] Cloud Armor (WAF)
- [ ] Monitoring complet

## 🏗 Structure du Projet

```
cloud-native-project/
├── app/                    # Application NestJS
│   ├── src/               # Code source
│   ├── test/              # Tests
│   ├── Dockerfile         # Image production
│   └── Dockerfile.dev     # Image développement
├── terraform/             # Infrastructure as Code
│   ├── environments/      # Par environnement
│   └── modules/           # Modules réutilisables
├── k8s/                   # Manifests Kubernetes (à créer)
│   ├── base/             # Configs de base
│   └── overlays/         # Par environnement
├── monitoring/           # Stack observabilité (à créer)
├── .github/              # CI/CD workflows (à créer)
├── docker-compose.yml    # Stack locale
├── Makefile             # Commandes raccourcies
└── README.md            # Ce fichier
```

## 🎯 Prochaines Étapes

1. **Implémenter une vraie API** : Ajoute des entités (User, Post) avec TypeORM
2. **Ajouter des tests** : Unit tests et tests e2e
3. **Setup Terraform** : Commence par créer un projet GCP et un bucket pour le state
4. **Kubernetes local** : Installe Minikube et convertis docker-compose en manifests K8s

## 📖 Ressources Utiles

- [NestJS Documentation](https://docs.nestjs.com)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [Terraform GCP Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [OpenTelemetry Node.js](https://opentelemetry.io/docs/instrumentation/js/)

## 🤝 Contribution

Ce projet est à des fins d'apprentissage. N'hésite pas à expérimenter et casser des choses !

---

**Happy Learning!** 🎉# cloud-native-project