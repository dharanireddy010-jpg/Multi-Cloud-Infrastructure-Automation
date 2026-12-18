
terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 3.6.0"
    }
  }
}

provider "kubernetes" {
  config_path = "/mnt/c/Users/dhara/.kube/config"
}

module "lab_namespace" {
  source = "./modules/namespace"

  namespace_name = "multi-cloud-lab"
  environment    = "development"
}

output "namespace_name" {
  value = module.lab_namespace.namespace_name
}
module "development_namespace" {
  source = "./modules/namespace"

  namespace_name = "multi-cloud-development"
  environment    = "development"
}