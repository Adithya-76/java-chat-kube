# CloudChat - DevOps Real-time Chat Application

A high-performance real-time chat application built with Java, Spring Boot, WebSockets, Docker, and Kubernetes. This project serves as a complete DevOps demonstration for containerized microservices.

## Features
- **Real-time Communication**: WebSocket-based messaging with STOMP protocol.
- **Modern UI**: Dark-themed, responsive interface with a premium feel.
- **Dockerized**: Optimized multi-stage Docker build.
- **K8s Ready**: Deployment and Service manifests included for cloud-native orchestration.

## Getting Started

### Prerequisites
- Docker
- Kubernetes (Minikube or Docker Desktop K8s)
- Maven (optional, if building## How to Run Permanently

To ensure the app runs correctly every time, use the provided startup script:

### 1. One-Click Start (Recommended)
Just double-click **`run.bat`** in the project folder.
- It will automatically check if Docker is running.
- If Docker is ON: It runs via **Docker Compose** on port 9090.
- If Docker is OFF: It runs via **Local Java** on port 9090.

### 2. Manual Docker Run
If you prefer manual commands:
```bash
docker-compose up --build
```

### 3. Ports to Remember
- **Localhost**: `http://localhost:9090`
- **Kubernetes (if deployed)**: `http://localhost:80` (requires Docker Desktop K8s)

### 2. Deploy to Kubernetes
Ensure your K8s cluster is running:
```bash
kubectl apply -f k8s/chat-app.yaml
```

Check the status:
```bash
kubectl get pods
kubectl get services
```

If using Minikube, get the service URL:
```bash
minikube service java-chat-service
```

## Project Structure
- `src/main/java`: Spring Boot backend (WebSocket controller & config).
- `src/main/resources/static`: Frontend HTML/CSS/JS.
- `Dockerfile`: Multi-stage build instructions.
- `k8s/`: Kubernetes manifest files.

## DevOps Considerations
- **Scalability**: The K8s deployment is configured with 2 replicas by default.
- **Resource Management**: CPU and Memory limits/requests are defined in the deployment.
- **Networking**: Configured with a LoadBalancer service for external access.
