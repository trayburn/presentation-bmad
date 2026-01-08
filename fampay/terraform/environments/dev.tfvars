# Development environment configuration
project_id  = "fampay-dev"
environment = "dev"
region      = "us-central1"

# Smaller instances for dev
db_tier              = "db-f1-micro"
db_disk_size         = 10
redis_memory_size_gb = 1

# Minimal scaling for dev
cloud_run_min_instances = 0
cloud_run_max_instances = 2
