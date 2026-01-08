# Secret Manager secrets for sensitive configuration

# Database connection strings
resource "google_secret_manager_secret" "family_db_url" {
  secret_id = "family-db-url-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "family_db_url" {
  secret      = google_secret_manager_secret.family_db_url.id
  secret_data = "postgresql://${google_sql_user.family.name}:${random_password.family_db.result}@/${google_sql_database.family.name}?host=/cloudsql/${google_sql_database_instance.family.connection_name}"
}

resource "google_secret_manager_secret" "request_db_url" {
  secret_id = "request-db-url-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "request_db_url" {
  secret      = google_secret_manager_secret.request_db_url.id
  secret_data = "postgresql://${google_sql_user.request.name}:${random_password.request_db.result}@/${google_sql_database.request.name}?host=/cloudsql/${google_sql_database_instance.request.connection_name}"
}

resource "google_secret_manager_secret" "approval_db_url" {
  secret_id = "approval-db-url-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "approval_db_url" {
  secret      = google_secret_manager_secret.approval_db_url.id
  secret_data = "postgresql://${google_sql_user.approval.name}:${random_password.approval_db.result}@/${google_sql_database.approval.name}?host=/cloudsql/${google_sql_database_instance.approval.connection_name}"
}

resource "google_secret_manager_secret" "payment_db_url" {
  secret_id = "payment-db-url-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "payment_db_url" {
  secret      = google_secret_manager_secret.payment_db_url.id
  secret_data = "postgresql://${google_sql_user.payment.name}:${random_password.payment_db.result}@/${google_sql_database.payment.name}?host=/cloudsql/${google_sql_database_instance.payment.connection_name}"
}

resource "google_secret_manager_secret" "notification_db_url" {
  secret_id = "notification-db-url-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "notification_db_url" {
  secret      = google_secret_manager_secret.notification_db_url.id
  secret_data = "postgresql://${google_sql_user.notification.name}:${random_password.notification_db.result}@/${google_sql_database.notification.name}?host=/cloudsql/${google_sql_database_instance.notification.connection_name}"
}

# External service API keys (to be populated manually)
resource "google_secret_manager_secret" "stripe_secret_key" {
  secret_id = "stripe-secret-key-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret" "stripe_webhook_secret" {
  secret_id = "stripe-webhook-secret-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret" "twilio_account_sid" {
  secret_id = "twilio-account-sid-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret" "twilio_auth_token" {
  secret_id = "twilio-auth-token-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret" "sendgrid_api_key" {
  secret_id = "sendgrid-api-key-${var.environment}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret" "firebase_admin_key" {
  secret_id = "firebase-admin-key-${var.environment}"

  replication {
    auto {}
  }
}
