# Kubernetes DevOps Platform

A hands-on DevOps and Kubernetes project focused on deploying and managing containerized applications using Kubernetes.

## Project Overview

This project demonstrates a Kubernetes-based environment with an Nginx web server and PostgreSQL database. It includes persistent storage, Kubernetes Secrets, and NodePort services for application and database connectivity.

The project is being developed incrementally to explore practical DevOps and infrastructure engineering concepts.

## Architecture

```mermaid
flowchart TD
    A[Client / Browser] --> B[NodePort Service: 32165]
    B --> C[Nginx Deployment]
    D[Database Client] --> E[NodePort Service: 30432]
    E --> F[PostgreSQL Deployment]
    F --> G[PersistentVolumeClaim]
    G --> H[PersistentVolume]
    I[Kubernetes Secret] --> F
```

## Technologies Used

- Ubuntu Server
- Kubernetes
- kubeadm
- containerd
- Calico CNI
- Nginx
- PostgreSQL 16
- PersistentVolumes and PersistentVolumeClaims
- Kubernetes Secrets
- Git and GitHub
- VirtualBox

## Current Implementations



- Kubernetes single-node cluster setup.
- Nginx deployment exposed through NodePort.
- PostgreSQL deployment.
- Persistent storage using PV and PVC.
- Database credentials managed through Kubernetes Secrets.
- Application and database connectivity verification.
- Nginx readiness and liveness HTTP health probes.
- Kubernetes health monitoring and automatic container recovery configuration.
- CPU and memory requests and limits for Nginx.
- Metrics Server for live Node and Pod CPU/memory monitoring.
- Kubernetes Metrics API integration.
- Lab-only kubelet TLS verification workaround for Metrics Server.
- Terraform Kubernetes provider integration.
- Modular Terraform infrastructure using reusable child modules.
- Nginx Deployment and ClusterIP Service managed through Terraform.
- PostgreSQL Deployment and NodePort Service managed through Terraform.
- PersistentVolume and PersistentVolumeClaim managed through Terraform.
- Root Terraform module orchestrating Nginx and PostgreSQL modules.
- Terraform outputs for deployment, service, PV and PVC names.
- Helm chart created for Nginx application deployment.

## Repository Structure

```text
kubernetes-devops-platform/
├── kubernetes/
│   ├── nginx/
│   │   └── deployment.yaml
│   ├── metrics-server/
│   │   └── components.yaml
│   └── postgresql/
│       ├── deployment.yaml
│       ├── service.yaml
│       └── storage.yaml
├── docs/
├── scripts/
├── .gitignore
└── README.md
```

## Terraform Infrastructure

Terraform configuration is organized using reusable modules.

### Module Structure

```text
terraform/
├── main.tf
├── providers.tf
├── outputs.tf
├── .terraform.lock.hcl
└── modules/
    ├── nginx/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── postgresql/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf

```


Closing backticks ke baad aur `## Verification` se pehle ye add karo:

````markdown
### Terraform Commands
```
```bash
cd terraform
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform state list
terraform output
```

## Verification

Check cluster nodes:

```bash
kubectl get nodes -o wide
```

Check pods:

```bash
kubectl get pods -o wide
```

Check services:

```bash
kubectl get services
```

Check persistent storage:

```bash
kubectl get pv,pvc
```

Check PostgreSQL deployment:

```bash
kubectl get deployment postgres
```

## Security

- Database password is managed using a Kubernetes Secret.
- Sensitive environment files and private keys are excluded through `.gitignore`.
- Credentials are not stored directly in the deployment manifest.

**Note:** Kubernetes Secrets require additional production security controls, including encryption at rest and restrictive RBAC permissions.

## Future Enhancements

- Kubernetes health probes and resource management.
- Helm-based deployments.
- Ingress and TLS.
- RBAC and Network Policies.
- Prometheus and Grafana monitoring.
- Centralized logging with Loki.
- Horizontal Pod Autoscaling.
- GitHub Actions CI/CD.
- Argo CD GitOps.
- Backup and disaster recovery.
- Kubernetes health probes and resource management.

## Author

Ali Haider

GitHub: https://github.com/alihaider990
