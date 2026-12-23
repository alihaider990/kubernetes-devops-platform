variable "deployment_name" {
  description = "Name of Kubernetes Deployment"
  type        = string
}

variable "service_name" {
  description = "Name of Kubernetes Service"
  type        = string
}

variable "image" {
  description = "Container image"
  type        = string
}

variable "replicas" {
  description = "Number of application replicas"
  type        = number
}

variable "container_port" {
  description = "Container port"
  type        = number
}

variable "service_port" {
  description = "Kubernetes Service port"
  type        = number
}
