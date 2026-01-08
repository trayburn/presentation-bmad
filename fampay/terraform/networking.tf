# Networking configuration for FamPay

# VPC Network
resource "google_compute_network" "fampay" {
  name                    = "fampay-network-${var.environment}"
  auto_create_subnetworks = false
}

# Subnet for services
resource "google_compute_subnetwork" "fampay" {
  name          = "fampay-subnet-${var.environment}"
  ip_cidr_range = "10.0.0.0/24"
  region        = var.region
  network       = google_compute_network.fampay.id

  private_ip_google_access = true
}

# VPC Access Connector for Cloud Run to access VPC resources (Redis, Cloud SQL)
resource "google_vpc_access_connector" "fampay" {
  name          = "fampay-connector-${var.environment}"
  region        = var.region
  ip_cidr_range = "10.8.0.0/28"
  network       = google_compute_network.fampay.name
}

# Private service connection for Cloud SQL
resource "google_compute_global_address" "private_ip" {
  name          = "fampay-private-ip-${var.environment}"
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = 16
  network       = google_compute_network.fampay.id
}

resource "google_service_networking_connection" "private_vpc_connection" {
  network                 = google_compute_network.fampay.id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.private_ip.name]
}
