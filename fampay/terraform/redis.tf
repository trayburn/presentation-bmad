# Redis (Memorystore) for caching and session management

resource "google_redis_instance" "fampay" {
  name           = "fampay-redis-${var.environment}"
  tier           = var.environment == "prod" ? "STANDARD_HA" : "BASIC"
  memory_size_gb = var.redis_memory_size_gb

  region             = var.region
  authorized_network = google_compute_network.fampay.id

  redis_version = "REDIS_7_0"

  display_name = "FamPay Redis ${var.environment}"

  labels = {
    environment = var.environment
    service     = "fampay"
  }
}
