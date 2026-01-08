# Production environment configuration
project_id  = "fampay-prod"
environment = "prod"
region      = "us-central1"

# Production-grade instances
db_tier              = "db-custom-2-7680"
db_disk_size         = 50
redis_memory_size_gb = 5

# Production scaling
cloud_run_min_instances = 2
cloud_run_max_instances = 20
