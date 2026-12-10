terraform {
  required_version = ">= 1.9.0"
  backend "kubernetes" {
    secret_suffix = "fastapi-state"
    config_path   = "~/.kube/config"
    insecure      = true
  }
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.33"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
  insecure    = true
}

variable "namespace_name" {
  description = "Existing OpenShift Developer Sandbox namespace"
  type        = string
}

resource "kubernetes_config_map" "app_config" {
  metadata {
    name      = "fastapi-config"
    namespace = var.namespace_name
  }

  data = {
    APP_NAME    = "fastapi-starter"
    ENVIRONMENT = "production"
  }
}
