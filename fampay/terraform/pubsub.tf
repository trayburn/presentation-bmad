# Pub/Sub topics and subscriptions for event-driven architecture

# Request events
resource "google_pubsub_topic" "request_created" {
  name = "request-created-${var.environment}"

  message_retention_duration = "86400s" # 24 hours
}

resource "google_pubsub_topic" "request_updated" {
  name = "request-updated-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "request_expired" {
  name = "request-expired-${var.environment}"

  message_retention_duration = "86400s"
}

# Approval events
resource "google_pubsub_topic" "approval_approved" {
  name = "approval-approved-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "approval_declined" {
  name = "approval-declined-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "approval_countered" {
  name = "approval-countered-${var.environment}"

  message_retention_duration = "86400s"
}

# Payment events
resource "google_pubsub_topic" "payment_initiated" {
  name = "payment-initiated-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "payment_completed" {
  name = "payment-completed-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "payment_failed" {
  name = "payment-failed-${var.environment}"

  message_retention_duration = "86400s"
}

# Notification events
resource "google_pubsub_topic" "notification_sent" {
  name = "notification-sent-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "notification_delivered" {
  name = "notification-delivered-${var.environment}"

  message_retention_duration = "86400s"
}

# User/Family events
resource "google_pubsub_topic" "user_created" {
  name = "user-created-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "family_created" {
  name = "family-created-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "member_invited" {
  name = "member-invited-${var.environment}"

  message_retention_duration = "86400s"
}

resource "google_pubsub_topic" "member_joined" {
  name = "member-joined-${var.environment}"

  message_retention_duration = "86400s"
}

# Subscriptions for Notification Service (listens to many events)
resource "google_pubsub_subscription" "notification_request_created" {
  name  = "notification-request-created-${var.environment}"
  topic = google_pubsub_topic.request_created.name

  ack_deadline_seconds = 20

  push_config {
    push_endpoint = "${google_cloud_run_service.notification.status[0].url}/events/request-created"

    oidc_token {
      service_account_email = google_service_account.notification_service.email
    }
  }

  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }
}

resource "google_pubsub_subscription" "notification_approval_approved" {
  name  = "notification-approval-approved-${var.environment}"
  topic = google_pubsub_topic.approval_approved.name

  ack_deadline_seconds = 20

  push_config {
    push_endpoint = "${google_cloud_run_service.notification.status[0].url}/events/approval-approved"

    oidc_token {
      service_account_email = google_service_account.notification_service.email
    }
  }

  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }
}

resource "google_pubsub_subscription" "notification_payment_completed" {
  name  = "notification-payment-completed-${var.environment}"
  topic = google_pubsub_topic.payment_completed.name

  ack_deadline_seconds = 20

  push_config {
    push_endpoint = "${google_cloud_run_service.notification.status[0].url}/events/payment-completed"

    oidc_token {
      service_account_email = google_service_account.notification_service.email
    }
  }

  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }
}

# Subscription for Payment Service (listens to approval events)
resource "google_pubsub_subscription" "payment_approval_approved" {
  name  = "payment-approval-approved-${var.environment}"
  topic = google_pubsub_topic.approval_approved.name

  ack_deadline_seconds = 20

  push_config {
    push_endpoint = "${google_cloud_run_service.payment.status[0].url}/events/approval-approved"

    oidc_token {
      service_account_email = google_service_account.payment_service.email
    }
  }

  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }
}
