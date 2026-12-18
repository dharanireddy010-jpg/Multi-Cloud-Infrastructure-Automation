
variable "namespace_name" {
  description = "Name of the Kubernetes namespace"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

resource "kubernetes_namespace_v1" "this" {
  metadata {
    name = var.namespace_name

    labels = {
      project     = "multi-cloud-infrastructure"
      managed_by  = "opentofu"
      environment = var.environment
    }
  }
}

output "namespace_name" {
  value = kubernetes_namespace_v1.this.metadata[0].name
}
