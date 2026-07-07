variable "image" {
  description = "Docker image"
  type        = string
  default     = "vulntracker:latest"
}

variable "namespace" {
  description = "Kubernetes Namespace"
  type        = string
  default     = "default"
}