variable "app_name" {
    type = string
    default = "audiofixerapp"
}

variable "namespace" {
    type = string
    default = "default"
}

variable "image_name" {
    type = string
    default = "default"
}

variable "image_pullpolicy" {
    type = string
    default = "Never"
}

variable "container_port" {
    type = number
    default = 1800
}

variable "replicas" {
    type = number
    default = 1
}

variable "target_port"{
    type = number
    default = 1800
}