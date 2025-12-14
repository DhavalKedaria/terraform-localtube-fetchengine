terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0.0"
    }
  }
}

resource "kubernetes_manifest" "deployment"{
    manifest = yamldecode(
        templatefile("${path.module}/localtube.yaml",{
            app_name         = var.app_name
            image_name       = var.image_name
            replicas         = var.replicas
            container_port   = var.container_port
            namespace        = var.namespace
            image_pullpolicy = var.image_pullpolicy 
            }))
        }
resource "kubernetes_manifest" "service"{
    manifest = yamldecode(
        templatefile("${path.module}/svc.yaml",{
            app_name       = var.app_name
            container_port = var.container_port
            namespace      = var.namespace
            target_port    = var.target_port
        })
    )
}