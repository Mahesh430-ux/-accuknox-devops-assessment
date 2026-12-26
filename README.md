# AccuKnox DevOps Trainee Practical Assessment

## Overview

This repository contains my implementation of the AccuKnox DevOps Trainee Practical Assessment.

The project covers containerization, Kubernetes deployment, CI/CD automation, HTTPS configuration, and system monitoring using Bash and Python.

## Problem Statement 1: Wisecow Application

### Project Overview

The Wisecow application is containerized using Docker and deployed on Kubernetes.

### Technology Stack

- Docker
- Kubernetes
- GitHub Actions
- GitHub Container Registry (GHCR)
- Traefik Ingress Controller
- TLS/HTTPS

### Implementation

1. Cloned the Wisecow application.
2. Created a Dockerfile with the required application dependencies.
3. Built and tested the Docker image locally.
4. Created a GitHub Actions workflow to automatically build and push the image to GHCR.
5. Created Kubernetes Deployment and Service manifests.
6. Configured two application replicas.
7. Added readiness and liveness probes.
8. Installed Traefik as the Kubernetes Ingress Controller.
9. Configured Ingress routing and HTTPS using a TLS certificate.
10. Verified successful application access over HTTPS.

### Docker Image

`ghcr.io/mahesh430-ux/accuknox-devops-assessment:latest`

### Kubernetes Resources

- Deployment: `wisecow`
- Service: `wisecow-service`
- Ingress: `wisecow-ingress`
- Ingress Controller: Traefik
- Application Port: `4499`

### HTTPS Verification

The application was tested using:

```bash
curl -k -i --resolve wisecow.example.com:8443:127.0.0.1 https://wisecow.example.com:8443/
```

Expected result: HTTP 200.

**Note:** A self-signed TLS certificate was used for local testing. It provides encrypted HTTPS communication but is not publicly trusted by browsers.

## Problem Statement 2: Automation Scripts

Two automation scripts were implemented.

### 1. System Health Monitoring

File: `scripts/system_health.sh`

Features:

- CPU usage monitoring.
- Memory usage monitoring.
- Disk usage monitoring.
- Running process count.
- Threshold-based alerts.
- Logging of monitoring activity.

Run:

```bash
bash scripts/system_health.sh
```

Log file:

`logs/system-health.log`

### 2. Application Health Checker

File: `scripts/application_health.py`

Features:

- Accepts an application URL.
- Sends an HTTP GET request.
- Checks the HTTP response status.
- Reports whether the application is available.
- Handles connection errors and timeouts.

Run:

```bash
python3 scripts/application_health.py http://localhost:4499
```

## Repository Structure

```text
accuknox-devops-assessment/
│
├── .github/
│   └── workflows/
│       └── docker-build.yml
│
├── evidence/
│   ├── kubernetes-pods.txt
│   ├── kubernetes-services.txt
│   ├── ingress-status.txt
│   ├── ingress-details.txt
│   └── tls-secret-status.txt
│
├── logs/
│   └── system-health.log
│
├── scripts/
│   ├── system_health.sh
│   └── application_health.py
│
├── wisecow/
│   ├── Dockerfile
│   ├── .dockerignore
│   ├── wisecow.sh
│   └── kubernetes/
│       ├── deployment.yaml
│       ├── service.yaml
│       └── ingress.yaml
│
└── README.md
```

## CI/CD Workflow

The GitHub Actions workflow is located at:

`.github/workflows/docker-build.yml`

It automatically:

1. Checks out the repository.
2. Authenticates with GitHub Container Registry using `GITHUB_TOKEN`.
3. Builds the Docker image.
4. Pushes the image to GHCR.

The workflow runs on pushes to the `main` branch and supports manual execution.

## Deployment Instructions

Apply the Kubernetes resources:

```bash
kubectl apply -f wisecow/kubernetes/deployment.yaml
kubectl apply -f wisecow/kubernetes/service.yaml
kubectl apply -f wisecow/kubernetes/ingress.yaml
```

Check deployment:

```bash
kubectl get pods
kubectl get services
kubectl get ingress
```

For local HTTPS testing, configure the `wisecow.example.com` hostname to resolve to the local Traefik endpoint and create the Kubernetes TLS secret before applying the Ingress.

## Evidence

The `evidence/` directory contains Kubernetes resource status and Ingress configuration captured during testing.

## Security Considerations

- GitHub Actions uses the built-in `GITHUB_TOKEN` for GHCR authentication.
- No registry credentials are hardcoded in the workflow.
- TLS private keys are not stored in the repository.
- The TLS certificate used in this assessment is self-signed and intended for local testing.

## Conclusion

This assessment demonstrates practical experience with Docker containerization, Kubernetes deployment, CI/CD automation, Ingress configuration, HTTPS, and infrastructure monitoring using Bash and Python.
