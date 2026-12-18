
# Multi-Cloud Infrastructure Automation and Self-Service Platform

## 1. Project Overview

An individual, resume-oriented Cloud DevOps and Platform Engineering project demonstrating Infrastructure as Code (IaC), Kubernetes orchestration, and self-service application provisioning.

The platform combines OpenTofu and Crossplane to automate infrastructure configuration and Kubernetes resource management.

It uses a local Kubernetes environment to demonstrate infrastructure automation without requiring paid AWS, Azure, or GCP resources.

## 2. Key Features

- Infrastructure as Code using OpenTofu.
- Reusable infrastructure modules.
- Automated Kubernetes namespace provisioning.
- Crossplane-based self-service platform API.
- Custom WebApp resource definition using Crossplane XRD.
- Automated Kubernetes Deployment and Service creation.
- Configurable container image and replica count.
- Application scaling from 2 to 3 replicas.
- GitHub Actions continuous integration.
- Automated security scanning using Checkov.
- Local Kubernetes cluster using kind and Docker Desktop.

## 3. Technology Stack

| Category | Technologies |
|---|---|
| Infrastructure as Code | OpenTofu |
| Platform Engineering | Crossplane |
| Container Orchestration | Kubernetes |
| Local Cluster | kind |
| Container Runtime | Docker Desktop |
| Package Management | Helm |
| Application | Nginx |
| CI/CD | GitHub Actions |
| Security Scanning | Checkov |
| Version Control | Git and GitHub |
| Development Environment | Windows 11, Ubuntu WSL, VS Code |

## 4. Architecture

```mermaid
flowchart TD
    A[Developer] --> B[WebApp YAML Request]
    B --> C[Crossplane XRD]
    C --> D[Crossplane Composition]
    D --> E[Patch and Transform Function]
    E --> F[Kubernetes Provider]
    F --> G[Deployment]
    F --> H[ClusterIP Service]
    G --> I[Nginx Pods]
    H --> I

    J[OpenTofu] --> K[Kubernetes Namespaces]
    L[GitHub Repository] --> M[GitHub Actions]
    M --> N[OpenTofu Validation]
    M --> O[Checkov Security Scan]
```

## 5. Project Implementation

### OpenTofu Infrastructure Automation

- Created reusable namespace modules.
- Configured Kubernetes provider integration.
- Provisioned development and lab namespaces.
- Validated infrastructure configuration.

### Crossplane Self-Service Platform

- Installed Crossplane v2.
- Configured the Kubernetes provider.
- Created a custom WebApp Composite Resource Definition.
- Created a Composition using the Patch and Transform function.
- Configured a namespaced Kubernetes ProviderConfig.
- Automated Deployment and Service provisioning.

### Kubernetes Application Deployment

- Deployed Nginx using a custom WebApp request.
- Created two application replicas initially.
- Exposed the application through a ClusterIP Service.
- Verified the Nginx welcome page through port forwarding.
- Updated the requested replica count from 2 to 3.
- Verified that all three replicas became ready.

### CI/CD and Security

GitHub Actions automates:

1. OpenTofu formatting checks.
2. OpenTofu initialization and validation.
3. Checkov infrastructure and Kubernetes security scanning.

The workflow was successfully executed on GitHub.

## 6. Self-Service Application Example

Developers can request an application using a simple YAML manifest:

```yaml
apiVersion: platform.example.com/v1alpha1
kind: WebApp
metadata:
  name: demo-webapp
  namespace: crossplane-managed
spec:
  image: nginx:1.27
  replicas: 3
```

Crossplane processes the request through its Composition and provisions the corresponding Kubernetes Deployment and Service.

## 7. Project Validation Results

| Test | Result |
|---|---|
| OpenTofu formatting | Passed |
| OpenTofu validation | Passed |
| Namespace provisioning | Passed |
| Crossplane WebApp synchronization | Passed |
| Deployment creation | Passed |
| Service creation | Passed |
| Nginx browser access | Passed |
| Scaling from 2 to 3 replicas | Passed |
| GitHub Actions validation | Passed |
| Checkov workflow | Passed |

## 8. Repository Structure

```text
Multi-Cloud-Infrastructure-Automation/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── infrastructure/
│   ├── main.tf
│   └── modules/
│       └── namespace/
│           └── main.tf
│
├── crossplane/
│   ├── provider.yaml
│   ├── providerconfig.yaml
│   ├── rbac.yaml
│   ├── namespace.yaml
│   ├── deployment.yaml
│   └── platform-api/
│       ├── webapp-xrd.yaml
│       ├── webapp-composition-v4.yaml
│       ├── function-patch-and-transform.yaml
│       ├── providerconfig-v2.yaml
│       └── demo-webapp.yaml
│
├── documentation/
│   └── README.md
│
├── kubernetes/
├── gitops/
├── scripts/
├── tests/
│
├── .gitignore
└── PROJECT_OVERVIEW.md
```

## 9. Future Enhancements

- AWS, Azure and GCP provider integrations.
- GitOps deployment using Argo CD.
- Monitoring with Prometheus and Grafana.
- Expanded automated infrastructure testing.
- Policy enforcement and advanced platform governance.

## 10. Project Status

The local Kubernetes-based infrastructure automation and self-service provisioning prototype has been implemented and tested successfully.

**Implementation scope:** This project currently demonstrates infrastructure automation on a local Kubernetes cluster. It does not claim actual resource provisioning across AWS, Azure or GCP.
