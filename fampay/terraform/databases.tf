# Cloud SQL instances for each service (database-per-service pattern)

# Family Service Database
resource "google_sql_database_instance" "family" {
  name             = "fampay-family-${var.environment}"
  database_version = "POSTGRES_16"
  region           = var.region

  settings {
    tier      = var.db_tier
    disk_size = var.db_disk_size
    disk_type = "PD_SSD"

    backup_configuration {
      enabled                        = var.environment == "prod"
      point_in_time_recovery_enabled = var.environment == "prod"
    }

    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.fampay.id
    }

    database_flags {
      name  = "log_min_duration_statement"
      value = "1000"
    }
  }

  deletion_protection = var.environment == "prod"
}

resource "google_sql_database" "family" {
  name     = "family_db"
  instance = google_sql_database_instance.family.name
}

resource "google_sql_user" "family" {
  name     = "fampay_family"
  instance = google_sql_database_instance.family.name
  password = random_password.family_db.result
}

# Request Service Database
resource "google_sql_database_instance" "request" {
  name             = "fampay-request-${var.environment}"
  database_version = "POSTGRES_16"
  region           = var.region

  settings {
    tier      = var.db_tier
    disk_size = var.db_disk_size
    disk_type = "PD_SSD"

    backup_configuration {
      enabled                        = var.environment == "prod"
      point_in_time_recovery_enabled = var.environment == "prod"
    }

    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.fampay.id
    }
  }

  deletion_protection = var.environment == "prod"
}

resource "google_sql_database" "request" {
  name     = "requests_db"
  instance = google_sql_database_instance.request.name
}

resource "google_sql_user" "request" {
  name     = "fampay_request"
  instance = google_sql_database_instance.request.name
  password = random_password.request_db.result
}

# Approval Service Database
resource "google_sql_database_instance" "approval" {
  name             = "fampay-approval-${var.environment}"
  database_version = "POSTGRES_16"
  region           = var.region

  settings {
    tier      = var.db_tier
    disk_size = var.db_disk_size
    disk_type = "PD_SSD"

    backup_configuration {
      enabled                        = var.environment == "prod"
      point_in_time_recovery_enabled = var.environment == "prod"
    }

    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.fampay.id
    }
  }

  deletion_protection = var.environment == "prod"
}

resource "google_sql_database" "approval" {
  name     = "approvals_db"
  instance = google_sql_database_instance.approval.name
}

resource "google_sql_user" "approval" {
  name     = "fampay_approval"
  instance = google_sql_database_instance.approval.name
  password = random_password.approval_db.result
}

# Payment Service Database
resource "google_sql_database_instance" "payment" {
  name             = "fampay-payment-${var.environment}"
  database_version = "POSTGRES_16"
  region           = var.region

  settings {
    tier      = var.db_tier
    disk_size = var.db_disk_size
    disk_type = "PD_SSD"

    backup_configuration {
      enabled                        = var.environment == "prod"
      point_in_time_recovery_enabled = var.environment == "prod"
    }

    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.fampay.id
    }
  }

  deletion_protection = var.environment == "prod"
}

resource "google_sql_database" "payment" {
  name     = "payments_db"
  instance = google_sql_database_instance.payment.name
}

resource "google_sql_user" "payment" {
  name     = "fampay_payment"
  instance = google_sql_database_instance.payment.name
  password = random_password.payment_db.result
}

# Notification Service Database
resource "google_sql_database_instance" "notification" {
  name             = "fampay-notification-${var.environment}"
  database_version = "POSTGRES_16"
  region           = var.region

  settings {
    tier      = var.db_tier
    disk_size = var.db_disk_size
    disk_type = "PD_SSD"

    backup_configuration {
      enabled                        = var.environment == "prod"
      point_in_time_recovery_enabled = var.environment == "prod"
    }

    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.fampay.id
    }
  }

  deletion_protection = var.environment == "prod"
}

resource "google_sql_database" "notification" {
  name     = "notifications_db"
  instance = google_sql_database_instance.notification.name
}

resource "google_sql_user" "notification" {
  name     = "fampay_notification"
  instance = google_sql_database_instance.notification.name
  password = random_password.notification_db.result
}

# Random passwords for database users
resource "random_password" "family_db" {
  length  = 32
  special = false
}

resource "random_password" "request_db" {
  length  = 32
  special = false
}

resource "random_password" "approval_db" {
  length  = 32
  special = false
}

resource "random_password" "payment_db" {
  length  = 32
  special = false
}

resource "random_password" "notification_db" {
  length  = 32
  special = false
}
