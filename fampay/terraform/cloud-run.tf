# Cloud Run services for FamPay microservices

# Family Service
resource "google_cloud_run_service" "family" {
  name     = "family-service"
  location = var.region

  template {
    spec {
      containers {
        image = "${var.region}-docker.pkg.dev/${var.project_id}/fampay/family-service:latest"

        ports {
          container_port = 8080
        }

        env {
          name  = "NODE_ENV"
          value = var.environment
        }

        env {
          name = "DATABASE_URL"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.family_db_url.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name  = "REDIS_HOST"
          value = google_redis_instance.fampay.host
        }

        env {
          name  = "PUBSUB_PROJECT_ID"
          value = var.project_id
        }

        resources {
          limits = {
            cpu    = "1000m"
            memory = "512Mi"
          }
        }
      }

      service_account_name = google_service_account.family_service.email
    }

    metadata {
      annotations = {
        "autoscaling.knative.dev/minScale"         = var.cloud_run_min_instances
        "autoscaling.knative.dev/maxScale"         = var.cloud_run_max_instances
        "run.googleapis.com/cloudsql-instances"    = google_sql_database_instance.family.connection_name
        "run.googleapis.com/vpc-access-connector"  = google_vpc_access_connector.fampay.id
        "run.googleapis.com/vpc-access-egress"     = "private-ranges-only"
      }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# Request Service
resource "google_cloud_run_service" "request" {
  name     = "request-service"
  location = var.region

  template {
    spec {
      containers {
        image = "${var.region}-docker.pkg.dev/${var.project_id}/fampay/request-service:latest"

        ports {
          container_port = 8080
        }

        env {
          name  = "NODE_ENV"
          value = var.environment
        }

        env {
          name = "DATABASE_URL"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.request_db_url.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name  = "REDIS_HOST"
          value = google_redis_instance.fampay.host
        }

        env {
          name  = "PUBSUB_PROJECT_ID"
          value = var.project_id
        }

        resources {
          limits = {
            cpu    = "1000m"
            memory = "512Mi"
          }
        }
      }

      service_account_name = google_service_account.request_service.email
    }

    metadata {
      annotations = {
        "autoscaling.knative.dev/minScale"         = var.cloud_run_min_instances
        "autoscaling.knative.dev/maxScale"         = var.cloud_run_max_instances
        "run.googleapis.com/cloudsql-instances"    = google_sql_database_instance.request.connection_name
        "run.googleapis.com/vpc-access-connector"  = google_vpc_access_connector.fampay.id
        "run.googleapis.com/vpc-access-egress"     = "private-ranges-only"
      }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# Approval Service
resource "google_cloud_run_service" "approval" {
  name     = "approval-service"
  location = var.region

  template {
    spec {
      containers {
        image = "${var.region}-docker.pkg.dev/${var.project_id}/fampay/approval-service:latest"

        ports {
          container_port = 8080
        }

        env {
          name  = "NODE_ENV"
          value = var.environment
        }

        env {
          name = "DATABASE_URL"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.approval_db_url.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name  = "REDIS_HOST"
          value = google_redis_instance.fampay.host
        }

        env {
          name  = "PUBSUB_PROJECT_ID"
          value = var.project_id
        }

        resources {
          limits = {
            cpu    = "1000m"
            memory = "512Mi"
          }
        }
      }

      service_account_name = google_service_account.approval_service.email
    }

    metadata {
      annotations = {
        "autoscaling.knative.dev/minScale"         = var.cloud_run_min_instances
        "autoscaling.knative.dev/maxScale"         = var.cloud_run_max_instances
        "run.googleapis.com/cloudsql-instances"    = google_sql_database_instance.approval.connection_name
        "run.googleapis.com/vpc-access-connector"  = google_vpc_access_connector.fampay.id
        "run.googleapis.com/vpc-access-egress"     = "private-ranges-only"
      }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# Payment Service
resource "google_cloud_run_service" "payment" {
  name     = "payment-service"
  location = var.region

  template {
    spec {
      containers {
        image = "${var.region}-docker.pkg.dev/${var.project_id}/fampay/payment-service:latest"

        ports {
          container_port = 8080
        }

        env {
          name  = "NODE_ENV"
          value = var.environment
        }

        env {
          name = "DATABASE_URL"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.payment_db_url.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name = "STRIPE_SECRET_KEY"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.stripe_secret_key.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name  = "REDIS_HOST"
          value = google_redis_instance.fampay.host
        }

        env {
          name  = "PUBSUB_PROJECT_ID"
          value = var.project_id
        }

        resources {
          limits = {
            cpu    = "1000m"
            memory = "512Mi"
          }
        }
      }

      service_account_name = google_service_account.payment_service.email
    }

    metadata {
      annotations = {
        "autoscaling.knative.dev/minScale"         = var.cloud_run_min_instances
        "autoscaling.knative.dev/maxScale"         = var.cloud_run_max_instances
        "run.googleapis.com/cloudsql-instances"    = google_sql_database_instance.payment.connection_name
        "run.googleapis.com/vpc-access-connector"  = google_vpc_access_connector.fampay.id
        "run.googleapis.com/vpc-access-egress"     = "private-ranges-only"
      }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# Notification Service
resource "google_cloud_run_service" "notification" {
  name     = "notification-service"
  location = var.region

  template {
    spec {
      containers {
        image = "${var.region}-docker.pkg.dev/${var.project_id}/fampay/notification-service:latest"

        ports {
          container_port = 8080
        }

        env {
          name  = "NODE_ENV"
          value = var.environment
        }

        env {
          name = "DATABASE_URL"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.notification_db_url.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name = "TWILIO_ACCOUNT_SID"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.twilio_account_sid.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name = "TWILIO_AUTH_TOKEN"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.twilio_auth_token.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name = "SENDGRID_API_KEY"
          value_from {
            secret_key_ref {
              name = google_secret_manager_secret.sendgrid_api_key.secret_id
              key  = "latest"
            }
          }
        }

        env {
          name  = "REDIS_HOST"
          value = google_redis_instance.fampay.host
        }

        env {
          name  = "PUBSUB_PROJECT_ID"
          value = var.project_id
        }

        resources {
          limits = {
            cpu    = "1000m"
            memory = "512Mi"
          }
        }
      }

      service_account_name = google_service_account.notification_service.email
    }

    metadata {
      annotations = {
        "autoscaling.knative.dev/minScale"         = var.cloud_run_min_instances
        "autoscaling.knative.dev/maxScale"         = var.cloud_run_max_instances
        "run.googleapis.com/cloudsql-instances"    = google_sql_database_instance.notification.connection_name
        "run.googleapis.com/vpc-access-connector"  = google_vpc_access_connector.fampay.id
        "run.googleapis.com/vpc-access-egress"     = "private-ranges-only"
      }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# IAM bindings for Cloud Run services (allow unauthenticated for API Gateway to reach)
resource "google_cloud_run_service_iam_member" "family_invoker" {
  service  = google_cloud_run_service.family.name
  location = google_cloud_run_service.family.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}

resource "google_cloud_run_service_iam_member" "request_invoker" {
  service  = google_cloud_run_service.request.name
  location = google_cloud_run_service.request.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}

resource "google_cloud_run_service_iam_member" "approval_invoker" {
  service  = google_cloud_run_service.approval.name
  location = google_cloud_run_service.approval.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}

resource "google_cloud_run_service_iam_member" "payment_invoker" {
  service  = google_cloud_run_service.payment.name
  location = google_cloud_run_service.payment.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}

resource "google_cloud_run_service_iam_member" "notification_invoker" {
  service  = google_cloud_run_service.notification.name
  location = google_cloud_run_service.notification.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}
