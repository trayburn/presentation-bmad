# Service accounts for each microservice

# Family Service
resource "google_service_account" "family_service" {
  account_id   = "family-service-${var.environment}"
  display_name = "Family Service Account"
}

resource "google_project_iam_member" "family_pubsub_publisher" {
  project = var.project_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.family_service.email}"
}

resource "google_project_iam_member" "family_sql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.family_service.email}"
}

resource "google_secret_manager_secret_iam_member" "family_db_url_access" {
  secret_id = google_secret_manager_secret.family_db_url.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.family_service.email}"
}

# Request Service
resource "google_service_account" "request_service" {
  account_id   = "request-service-${var.environment}"
  display_name = "Request Service Account"
}

resource "google_project_iam_member" "request_pubsub_publisher" {
  project = var.project_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.request_service.email}"
}

resource "google_project_iam_member" "request_sql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.request_service.email}"
}

resource "google_secret_manager_secret_iam_member" "request_db_url_access" {
  secret_id = google_secret_manager_secret.request_db_url.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.request_service.email}"
}

# Approval Service
resource "google_service_account" "approval_service" {
  account_id   = "approval-service-${var.environment}"
  display_name = "Approval Service Account"
}

resource "google_project_iam_member" "approval_pubsub_publisher" {
  project = var.project_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.approval_service.email}"
}

resource "google_project_iam_member" "approval_sql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.approval_service.email}"
}

resource "google_secret_manager_secret_iam_member" "approval_db_url_access" {
  secret_id = google_secret_manager_secret.approval_db_url.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.approval_service.email}"
}

# Payment Service
resource "google_service_account" "payment_service" {
  account_id   = "payment-service-${var.environment}"
  display_name = "Payment Service Account"
}

resource "google_project_iam_member" "payment_pubsub_publisher" {
  project = var.project_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.payment_service.email}"
}

resource "google_project_iam_member" "payment_pubsub_subscriber" {
  project = var.project_id
  role    = "roles/pubsub.subscriber"
  member  = "serviceAccount:${google_service_account.payment_service.email}"
}

resource "google_project_iam_member" "payment_sql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.payment_service.email}"
}

resource "google_secret_manager_secret_iam_member" "payment_db_url_access" {
  secret_id = google_secret_manager_secret.payment_db_url.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.payment_service.email}"
}

resource "google_secret_manager_secret_iam_member" "payment_stripe_key_access" {
  secret_id = google_secret_manager_secret.stripe_secret_key.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.payment_service.email}"
}

# Notification Service
resource "google_service_account" "notification_service" {
  account_id   = "notification-service-${var.environment}"
  display_name = "Notification Service Account"
}

resource "google_project_iam_member" "notification_pubsub_publisher" {
  project = var.project_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.notification_service.email}"
}

resource "google_project_iam_member" "notification_pubsub_subscriber" {
  project = var.project_id
  role    = "roles/pubsub.subscriber"
  member  = "serviceAccount:${google_service_account.notification_service.email}"
}

resource "google_project_iam_member" "notification_sql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.notification_service.email}"
}

resource "google_secret_manager_secret_iam_member" "notification_db_url_access" {
  secret_id = google_secret_manager_secret.notification_db_url.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.notification_service.email}"
}

resource "google_secret_manager_secret_iam_member" "notification_twilio_sid_access" {
  secret_id = google_secret_manager_secret.twilio_account_sid.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.notification_service.email}"
}

resource "google_secret_manager_secret_iam_member" "notification_twilio_token_access" {
  secret_id = google_secret_manager_secret.twilio_auth_token.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.notification_service.email}"
}

resource "google_secret_manager_secret_iam_member" "notification_sendgrid_access" {
  secret_id = google_secret_manager_secret.sendgrid_api_key.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.notification_service.email}"
}
