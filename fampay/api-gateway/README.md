# API Gateway Configuration

This directory contains GCP API Gateway configuration for FamPay.

## Overview

The API Gateway handles:
- Request routing to backend services
- Authentication (JWT validation)
- Rate limiting
- CORS configuration

## Files

- `openapi.yaml` - OpenAPI 3.0 specification with GCP extensions
- `gateway-config.yaml` - API Gateway configuration

## Deployment

```bash
# Deploy the API config
gcloud api-gateway api-configs create fampay-config \
  --api=fampay-api \
  --openapi-spec=openapi.yaml \
  --project=$GCP_PROJECT_ID

# Deploy the gateway
gcloud api-gateway gateways create fampay-gateway \
  --api=fampay-api \
  --api-config=fampay-config \
  --location=$GCP_REGION \
  --project=$GCP_PROJECT_ID
```

## Local Development

For local development, services communicate directly without the gateway.
Use the docker-compose setup from the root directory.
