variable "deployment_name" {
  description = "PostgreSQL Deployment name"
  type        = string
}

variable "service_name" {
  description = "PostgreSQL Service name"
  type        = string
}

variable "image" {
  description = "PostgreSQL Docker image"
  type        = string
}

variable "database_name" {
  description = "PostgreSQL database name"
  type        = string
}

variable "database_user" {
  description = "PostgreSQL username"
  type        = string
}

variable "secret_name" {
  description = "Existing Kubernetes Secret name"
  type        = string
}

variable "pvc_name" {
  description = "Existing PersistentVolumeClaim name"
  type        = string
}

variable "pv_name" {
  description = "Existing PersistentVolume name"
  type        = string
}
