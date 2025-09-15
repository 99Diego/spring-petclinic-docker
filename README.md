# 🐾 Spring PetClinic - Dockerized

This project runs the **Spring PetClinic** application with a **MySQL database** using Docker and Docker Compose.  
It is part of my DevOps learning journey.

---

## ✨ Features
- Spring Boot + PetClinic application
- MySQL database in a separate container
- Persistent volume for database storage
- Healthcheck endpoint with Spring Actuator
- Multi-stage Docker build (builder + runtime)

---

## 📸 Screenshot
Application running locally

![PetClinic UI](./petclinic.png)

---

## 📦 Requirements
- Docker
- Docker Compose

---

## 🚀 Usage

### 1. Clone the repository
```bash
git clone https://github.com/99Diego/spring-petclinic-docker.git
cd spring-petclinic-docker
```
### 2. Build and start containers
```bash
docker compose up -d --build
```
### 3. Access the application 
```
PetClinic app → http://localhost:8080

MySQL service available inside Docker network (db:3306)
```

---

## ⚙️ Configuration
Database name: petclinic

User: petclinic

Password: petclinic

Root password: rootpassword

All environment variables can be modified in docker-compose.yml.

---

## 🛠️ Tech Stack

Spring Boot (Java 17, PetClinic demo app)

MySQL 8

Docker / Docker Compose

---

## 🔮 Next Steps / Future Improvements

CI/CD integration with Jenkins or GitHub Actions

Deployment to Kubernetes (Minikube or AWS EKS)

Monitoring with Prometheus & Grafana

## 🙌 Author

Made with ❤️ by Diego López (99Diego) as part of my DevOps learning journey.
