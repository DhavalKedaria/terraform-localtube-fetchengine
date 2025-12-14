variable "app_name" {
  type = string
  default = "fetchengine"
}

variable "replicas" {
  type    = number
  default = 1
}

variable "container_port" {
  type    = number
  default = 1500
}

variable "namespace" {
  type =string
  default = "default"
}

variable "target_port" {
  type = number
  default = 1500
}

variable "image_pullpolicy" {
  type = string
}

variable "image_name" {
  type = string
  default = "dhavalkedaria/fetchengine"
}