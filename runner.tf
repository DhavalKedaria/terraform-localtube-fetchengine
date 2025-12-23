terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0.0"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "docker-desktop"
  
  # FORCE Terraform to use local address
}

module "fetchengine" {
  source     = "./modules/fetchengine"
  app_name   = "fetchengine"
  image_name = "dk_media_server:latest"
  replicas   = 1
  container_port = 1500
  target_port    = 1500
  image_pullpolicy = "Never"
}

module "localtube" {
  source     = "./modules/localtube"
  app_name   = "localtube"
  image_name = "localtube:latest"
  replicas   = 1
  container_port = 5000
  target_port    = 5000
  image_pullpolicy = "Never"
}

module "audiofixerapp"{
  source = "./modules/audiofixerapp"
  app_name = "audiofixerapp"
  image_name = "audiofixerapp:latest"
  replicas = 1
  container_port = 1800
  namespace = "default"
  image_pullpolicy = "Never"
  target_port = 1800
}