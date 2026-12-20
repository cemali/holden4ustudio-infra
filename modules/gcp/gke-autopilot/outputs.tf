output "name" {
  description = "Cluster name."
  value       = google_container_cluster.this.name
}

output "location" {
  description = "Cluster region."
  value       = google_container_cluster.this.location
}

output "endpoint" {
  description = "Control plane endpoint (IP)."
  value       = google_container_cluster.this.endpoint
  sensitive   = true
}

output "get_credentials_command" {
  description = "Command that configures kubectl for this cluster."
  value       = "gcloud container clusters get-credentials ${google_container_cluster.this.name} --location=${google_container_cluster.this.location} --project=${var.project_id}${var.enable_ip_endpoints ? "" : " --dns-endpoint"}"
}

output "cluster_ca_certificate" {
  description = "Base64-encoded cluster CA certificate (for the helm/kubernetes providers)."
  value       = google_container_cluster.this.master_auth[0].cluster_ca_certificate
  sensitive   = true
}

output "dns_endpoint" {
  description = "DNS-based control plane endpoint (hostname)."
  value       = google_container_cluster.this.control_plane_endpoints_config[0].dns_endpoint_config[0].endpoint
}
