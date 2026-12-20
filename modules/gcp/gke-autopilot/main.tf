# GKE Autopilot cluster.
# Two safety nets, because this cluster runs the live POS:
#   1. deletion_protection: GKE/Terraform refuse to delete the cluster.
#   2. prevent_destroy: `terraform plan` FAILS if any change would destroy or
#      REPLACE the cluster, so an import mismatch can never rebuild it.
resource "google_container_cluster" "this" {
  project  = var.project_id
  name     = var.name
  location = var.location

  enable_autopilot    = true
  deletion_protection = var.deletion_protection

  # GCE resource labels (billing reports, inventory). Trivy GCP-0051.
  resource_labels = var.labels

  release_channel {
    channel = var.release_channel
  }

  # Control plane access (Trivy GCP-0061):
  # - DNS-based endpoint: every request is checked by Google IAM before it
  #   reaches Kubernetes, so it works from any IP (no allowlist to maintain).
  # - IP-based endpoints: turned off once kubectl/Terraform use the DNS endpoint.
  control_plane_endpoints_config {
    dns_endpoint_config {
      allow_external_traffic = var.enable_dns_endpoint
    }
    ip_endpoints_config {
      enabled = var.enable_ip_endpoints
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}
