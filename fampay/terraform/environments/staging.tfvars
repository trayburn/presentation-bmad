# Staging environment configuration
project_id  = "fampay-staging"
environment = "staging"
region      = "us-central1"

# Medium instances for staging
db_tier              = "db-custom-1-3840"
db_disk_size         = 20
redis_memory_size_gb = 2

# Moderate scaling for staging
cloud_run_min_instances = 1
cloud_run_max_instances = 5
