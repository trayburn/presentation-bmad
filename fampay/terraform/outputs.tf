# Output values for FamPay infrastructure

output "api_gateway_url" {
  description = "API Gateway URL"
  value       = google_api_gateway_gateway.fampay.default_hostname
}

output "family_service_url" {
  description = "Family Service Cloud Run URL"
  value       = google_cloud_run_service.family.status[0].url
}

output "request_service_url" {
  description = "Request Service Cloud Run URL"
  value       = google_cloud_run_service.request.status[0].url
}

output "approval_service_url" {
  description = "Approval Service Cloud Run URL"
  value       = google_cloud_run_service.approval.status[0].url
}

output "payment_service_url" {
  description = "Payment Service Cloud Run URL"
  value       = google_cloud_run_service.payment.status[0].url
}

output "notification_service_url" {
  description = "Notification Service Cloud Run URL"
  value       = google_cloud_run_service.notification.status[0].url
}

output "redis_host" {
  description = "Redis instance host"
  value       = google_redis_instance.fampay.host
  sensitive   = true
}

output "pubsub_topics" {
  description = "Pub/Sub topic names"
  value = {
    request_created      = google_pubsub_topic.request_created.name
    approval_approved    = google_pubsub_topic.approval_approved.name
    approval_declined    = google_pubsub_topic.approval_declined.name
    payment_completed    = google_pubsub_topic.payment_completed.name
    notification_sent    = google_pubsub_topic.notification_sent.name
    user_created         = google_pubsub_topic.user_created.name
    family_created       = google_pubsub_topic.family_created.name
  }
}
