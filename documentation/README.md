# Multi-Cloud Infrastructure Automation using OpenTofu and Crossplane

## 1. Project Overview

This is an individual, hands-on infrastructure automation project that demonstrates how OpenTofu and Crossplane can automate infrastructure management using a local Kubernetes environment.

The project uses Infrastructure as Code (IaC), Kubernetes orchestration, and automated configuration validation.

The implementation is local-first and does not require paid cloud infrastructure.

## 2. Objectives

- Automate Kubernetes namespace creation using OpenTofu.
- Manage Kubernetes resources using Crossplane.
- Deploy and manage containerized applications.
- Organize infrastructure using reusable modules.
- Validate infrastructure configuration automatically.
- Introduce CI workflows using GitHub Actions.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| OpenTofu | Infrastructure as Code |
| Crossplane | Kubernetes resource management |
| Kubernetes | Container orchestration |
| kind | Local Kubernetes cluster |
| Docker Desktop | Container runtime |
| Helm | Crossplane installation |
| Git and GitHub | Version control |
| GitHub Actions | CI automation |
| Nginx | Demo application |

## 4. Architecture

The project follows this workflow:

1. Docker Desktop provides the container runtime.
2. kind creates a local Kubernetes cluster.
3. OpenTofu provisions Kubernetes namespaces.
4. Crossplane manages Kubernetes resources.
5. Crossplane creates a namespace and an Nginx deployment.
6. GitHub Actions validates OpenTofu configuration.

## 5. Implementation

### OpenTofu

- Created a reusable namespace module.
- Configured the Kubernetes provider.
- Created `multi-cloud-lab` and `multi-cloud-development` namespaces.
- Used OpenTofu plan and apply to manage infrastructure.

### Crossplane

- Installed Crossplane using Helm.
- Installed and configured the Kubernetes provider.
- Configured provider credentials and RBAC permissions.
- Created a managed Kubernetes namespace.
- Deployed an Nginx application with two replicas.

### Application Testing

The Nginx application was accessed locally through Kubernetes port forwarding:

`http://localhost:8080`

The Nginx welcome page was displayed successfully.

## 6. Validation Results

| Test | Result |
|---|---|
| OpenTofu formatting | Passed |
| OpenTofu validation | Passed |
| OpenTofu namespace creation | Passed |
| Crossplane resource synchronization | Passed |
| Crossplane resource readiness | Passed |
| Nginx deployment | Passed |
| Nginx pod readiness | 2/2 Running |

## 7. CI/CD

A GitHub Actions workflow was created to:

- Check OpenTofu formatting.
- Initialize OpenTofu.
- Validate infrastructure configuration.

The workflow is configured for pushes and pull requests to the `main` branch.

## 8. Security and Cost Considerations

- Uses a local Kubernetes environment.
- Does not require cloud credentials.
- Avoids accidental paid cloud resource provisioning.
- Keeps Terraform/OpenTofu state files and local environment files out of Git.

## 9. Future Enhancements

- Integrate cloud provider configurations for AWS, Azure, and GCP.
- Add Argo CD for GitOps-based deployment.
- Add monitoring using Prometheus and Grafana.
- Implement automated infrastructure testing.
- Expand Crossplane resource management.

## 10. Conclusion

This project demonstrates practical knowledge of Infrastructure as Code, Kubernetes, Crossplane, OpenTofu, container orchestration, and CI automation through a locally implemented infrastructure automation environment.