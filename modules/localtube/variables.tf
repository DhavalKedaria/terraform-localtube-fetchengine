variable "app_name" {
  type = string
  default = "localtube"
}

variable "replicas" {
  type    = number
  default = 1
}

variable "container_port" {
  type    = number
  default = 5000
}

variable "namespace" {
  type =string
  default = "default"
}

variable "target_port" {
  type = number
  default = 5000
}

variable "image_pullpolicy" {
  type = string
}

variable "image_name" {
  type = string
  default = "dhavalkedaria/localtube"
}