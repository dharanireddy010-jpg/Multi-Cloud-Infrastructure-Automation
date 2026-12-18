# Multi-Cloud Infrastructure Automation

## Project Overview

An individual infrastructure automation project demonstrating Infrastructure as Code and Kubernetes-based resource management using OpenTofu and Crossplane.

The project uses a local Kubernetes environment to demonstrate automated infrastructure provisioning, resource orchestration, and configuration validation without requiring paid cloud resources.

## Key Features

- Infrastructure provisioning using OpenTofu.
- Reusable infrastructure modules.
- Kubernetes namespace automation.
- Crossplane-based resource management.
- Nginx application deployment with two replicas.
- GitHub Actions workflow for infrastructure validation.
- Local Kubernetes environment using kind and Docker Desktop.

## Technology Stack

- OpenTofu
- Crossplane
- Kubernetes
- kind
- Docker Desktop
- Helm
- Git
- GitHub Actions
- Nginx

## Project Structure

```text
Multi-Cloud-Infrastructure-Automation/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── crossplane/
│   ├── provider.yaml
│   ├── providerconfig.yaml
│   ├── rbac.yaml
│   ├── namespace.yaml
│   └── deployment.yaml
│
├── infrastructure/
│   ├── main.tf
│   └── modules/
│       └── namespace/
│           └── main.tf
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

## Implementation Highlights

### OpenTofu
Created reusable modules to provision Kubernetes namespaces and manage infrastructure declaratively.

### Crossplane
Installed Crossplane and its Kubernetes provider to manage Kubernetes resources through declarative manifests.

### Kubernetes
Created a local kind cluster and deployed an Nginx application with two replicas.

### CI Automation
Created a GitHub Actions workflow to check OpenTofu formatting and validate configuration.

## Validation

- OpenTofu formatting check: Passed.
- OpenTofu configuration validation: Passed.
- Kubernetes namespace provisioning: Passed.
- Crossplane synchronization: Passed.
- Nginx deployment: Passed.
- Two application pods: Running.

## Future Scope

- AWS, Azure, and GCP provider integrations.
- GitOps automation with Argo CD.
- Monitoring with Prometheus and Grafana.
- Automated infrastructure testing.

## Project Status

Local infrastructure automation prototype successfully implemented and validated.

**Note:** This project currently demonstrates infrastructure automation on a local Kubernetes cluster. It does not provision resources in actual AWS, Azure, or GCP accounts.