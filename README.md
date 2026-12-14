# DevOps Final Project – CI/CD & GitOps Pipeline

## 1. Project Overview

This project implements an automated CI/CD and GitOps pipeline for building, scanning, publishing, and deploying a containerized Flask application to Kubernetes.

The application displays:

`Hello World! DevOps Final Project`

The solution uses Jenkins for CI automation, Docker for containerization, Trivy for vulnerability scanning, Helm for Kubernetes packaging, and Argo CD for GitOps-based continuous deployment.

## 2. Technologies Used

- **Git & GitHub** – Source code management.
- **Python & Flask** – Web application.
- **Docker** – Container image creation.
- **Docker Hub** – Container image registry.
- **Jenkins** – CI/CD pipeline automation.
- **Trivy** – Container vulnerability scanning.
- **Kubernetes (K3s)** – Container orchestration.
- **Helm** – Kubernetes package management.
- **Argo CD** – GitOps continuous deployment.

## 3. Repository Structure

```text
Final_Project/
├── app/
│   ├── app.py
│   └── requirements.txt
├── argocd/
│   ├── application.yaml
│   └── environments.yaml
├── environments/
│   ├── dev/
│   │   └── values.yaml
│   ├── stage/
│   │   └── values.yaml
│   └── prod/
│       └── values.yaml
├── helm/
│   └── hello-world/
│       ├── Chart.yaml
│       ├── values.yaml
│       └── templates/
│           ├── deployment.yaml
│           └── service.yaml
├── k8s/
│   ├── namespace.yaml
│   ├── deployment.yaml
│   └── service.yaml
├── Dockerfile
├── Jenkinsfile
├── .dockerignore
├── .gitignore
└── README.md
```

## 4. CI/CD Pipeline – Jenkins

The Jenkins pipeline automates the following stages:

1. **Clone Repository** – Clones the GitHub repository.
2. **Docker Build** – Builds the Docker image.
3. **Docker Tag** – Tags the image.
4. **Trivy Scan** – Scans the image for HIGH and CRITICAL vulnerabilities, ignoring unfixed findings.
5. **Docker Hub Push** – Authenticates securely and pushes the image to Docker Hub.

Docker image repository:

`shmuel1984/hello-world`

Supported image tags:

- v1
- v2
- v3
- latest

The pipeline uses a Jenkins parameter named `IMAGE_TAG` to select the image version.

Docker Hub credentials are stored in Jenkins Credentials using the ID:

`dockerhub-credentials`

## 5. Docker Image

Build an image manually:

```bash
docker build -t shmuel1984/hello-world:v3 .
```

Run the container:

```bash
docker run -d -p 5000:5000 \
  --name final-project \
  shmuel1984/hello-world:v3
```

Test the application:

```bash
curl http://localhost:5000
```

Expected response:

```text
Hello World! DevOps Final Project
```

## 6. Kubernetes Deployment

The application is deployed to Kubernetes using:

- Deployment with two replicas in the original `final-project` namespace.
- Kubernetes Service.
- Readiness and liveness probes.
- Container image hosted on Docker Hub.

Check deployment status:

```bash
kubectl get deployments -A
kubectl get pods -A
kubectl get services -A
```

## 7. Helm Chart

The Helm chart is located at:

`helm/hello-world/`

Validate the chart:

```bash
helm lint helm/hello-world
```

Render the Dev configuration:

```bash
helm template hello-world helm/hello-world \
  -f environments/dev/values.yaml
```

The chart is shared across all environments. Each environment uses a separate values file.

## 8. Multi-Environment Deployment

Three separate environments are configured:

| Environment | Namespace | Replicas | Image Tag | NodePort |
|---|---|---:|---|---:|
| Dev | final-project-dev | 1 | v1 | 30084 |
| Stage | final-project-stage | 2 | v2 | 30082 |
| Prod | final-project-prod | 3 | v3 | 30083 |

Each environment has its own configuration:

- `environments/dev/values.yaml`
- `environments/stage/values.yaml`
- `environments/prod/values.yaml`

## 9. GitOps – Argo CD

Argo CD monitors the GitHub repository and automatically synchronizes Kubernetes resources.

The three environment applications are:

- `hello-world-dev`
- `hello-world-stage`
- `hello-world-prod`

The applications use:

- Automated synchronization.
- Automatic pruning.
- Self-healing.
- Automatic namespace creation.
- Helm chart with environment-specific values.

The original `final-project` Argo CD application remains configured to monitor the `k8s/` directory.

Apply the environment applications:

```bash
kubectl apply -f argocd/environments.yaml
```

Check synchronization and health:

```bash
kubectl get applications -n argocd
```

Expected status:

```text
hello-world-dev     Synced    Healthy
hello-world-stage   Synced    Healthy
hello-world-prod    Synced    Healthy
```

## 10. Application Access

The application is accessible through the Kubernetes NodePort services.

Replace the node IP with the IP address of your Kubernetes node if necessary.

| Environment | URL |
|---|---|
| Dev | http://192.168.175.131:30084 |
| Stage | http://192.168.175.131:30082 |
| Prod | http://192.168.175.131:30083 |

Test all environments:

```bash
for port in 30084 30082 30083; do
    curl http://192.168.175.131:$port
done
```

Expected response:

```text
Hello World! DevOps Final Project
```

## 11. Verification Commands

Check Kubernetes Pods:

```bash
kubectl get pods -n final-project-dev
kubectl get pods -n final-project-stage
kubectl get pods -n final-project-prod
```

Check Services:

```bash
kubectl get services -A
```

Check Argo CD:

```bash
kubectl get applications -n argocd
```

Check Docker images:

```bash
docker manifest inspect shmuel1984/hello-world:v1
docker manifest inspect shmuel1984/hello-world:v2
docker manifest inspect shmuel1984/hello-world:v3
```

## 12. Prerequisites

The following tools are required:

- Ubuntu Linux
- Git
- Docker
- Jenkins
- Python 3
- Kubernetes / K3s
- Helm
- Trivy
- Argo CD
- Docker Hub account
- GitHub account

## 13. Troubleshooting

**Docker build failure**

Check Docker service:

```bash
sudo systemctl status docker
```

**Jenkins Docker permission issues**

Check Jenkins group membership:

```bash
id jenkins
```

**Kubernetes Pod errors**

```bash
kubectl describe pods -n final-project-dev
kubectl get events -n final-project-dev
```

**ImagePullBackOff**

Verify the image exists:

```bash
docker manifest inspect shmuel1984/hello-world:v3
```

**Argo CD synchronization issues**

```bash
kubectl get applications -n argocd
kubectl describe application hello-world-dev -n argocd
```

**Helm validation**

```bash
helm lint helm/hello-world
```

## 14. Screenshots

Add screenshots demonstrating the successful execution of the project:

1. Jenkins Dashboard and successful pipeline.
2. Jenkins Docker Build stage.
3. Jenkins Trivy Scan stage.
4. Jenkins Docker Hub Push stage.
5. Docker Hub images and tags.
6. Kubernetes Pods running in Dev, Stage, and Prod.
7. Kubernetes Services and NodePorts.
8. Helm chart directory structure.
9. Argo CD applications showing Synced and Healthy.
10. Browser displaying the Hello World application in all three environments.

## 15. Final Results

The project successfully demonstrates an automated DevOps workflow:

- Automated CI pipeline using Jenkins.
- Docker image creation and versioning.
- Container vulnerability scanning using Trivy.
- Image publishing to Docker Hub.
- Kubernetes deployments using Helm.
- Three independent deployment environments.
- GitOps-based deployment and synchronization using Argo CD.
- Successful application access through Kubernetes NodePort services.

**Final verification:** All three environments reached `Synced` and `Healthy` status in Argo CD. All six environment Pods were running and ready, and all three application endpoints returned HTTP 200 OK.

---

**GitHub Repository:**  
https://github.com/hubgitsam/Final_project

**Docker Hub Repository:**  
https://hub.docker.com/r/shmuel1984/hello-world
