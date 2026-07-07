output "service_name" {
  value = kubernetes_service.vulntracker.metadata[0].name
}