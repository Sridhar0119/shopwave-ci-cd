# Shopwave DevOps Project

## 🚀 Overview
Microservices-based e-commerce application deployed on Kubernetes using CI/CD pipeline with Jenkins.

## 🧱 Architecture
- Frontend + 6 backend services
- API Gateway (Nginx)
- Kubernetes (EKS)
- Docker for containerization
- Jenkins for CI/CD

## ⚙️ CI/CD Flow
1. Git push triggers Jenkins
2. Docker images built
3. Images pushed to Docker Hub/ECR
4. Kubernetes manifests updated
5. Deployment applied to cluster
6. Rollout verified

## 🛠️ Run Locally
```bash
docker-compose up --build