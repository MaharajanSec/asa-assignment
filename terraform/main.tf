resource "kubernetes_deployment" "vulntracker" {

  metadata {
    name = "vulntracker"
  }

  spec {

    replicas = 1

    selector {
      match_labels = {
        app = "vulntracker"
      }
    }

    template {

      metadata {
        labels = {
          app = "vulntracker"
        }
      }

      spec {

        security_context {
          run_as_non_root = true
        }

        container {

          image = var.image
          name  = "vulntracker"

          port {
            container_port = 8000
          }

          resources {

            requests = {
              cpu    = "100m"
              memory = "128Mi"
            }

            limits = {
              cpu    = "500m"
              memory = "512Mi"
            }
          }

          security_context {

            allow_privilege_escalation = false
            read_only_root_filesystem  = true

            capabilities {
              drop = ["ALL"]
            }
          }

          env {

            name = "JWT_SECRET"

            value_from {

              secret_key_ref {
                name = "vulntracker-secret"
                key  = "jwt-secret"
              }
            }
          }

          liveness_probe {

            http_get {

              path = "/health"
              port = 8000
            }
          }

          readiness_probe {

            http_get {

              path = "/health"
              port = 8000
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "vulntracker" {

  metadata {
    name = "vulntracker"
  }

  spec {

    selector = {
      app = "vulntracker"
    }

    port {

      port        = 8000
      target_port = 8000
    }

    type = "ClusterIP"
}
}