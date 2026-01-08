# API Gateway configuration

resource "google_api_gateway_api" "fampay" {
  provider = google-beta
  api_id   = "fampay-api-${var.environment}"
}

resource "google_api_gateway_api_config" "fampay" {
  provider      = google-beta
  api           = google_api_gateway_api.fampay.api_id
  api_config_id = "fampay-config-${formatdate("YYYYMMDDhhmmss", timestamp())}"

  openapi_documents {
    document {
      path     = "openapi.yaml"
      contents = base64encode(templatefile("${path.module}/../api-gateway/openapi.yaml", {
        GCP_PROJECT_ID = var.project_id
        GCP_REGION     = var.region
      }))
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "google_api_gateway_gateway" "fampay" {
  provider   = google-beta
  api_config = google_api_gateway_api_config.fampay.id
  gateway_id = "fampay-gateway-${var.environment}"
  region     = var.region
}
