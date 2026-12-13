# Global static external IPv4 address for a GKE Ingress (global HTTPS load balancer).
# The Ingress refers to it by name (kubernetes.io/ingress.global-static-ip-name),
# and the DNS A record points at it. prevent_destroy keeps the address (and so the
# DNS record and certificate) from being lost by an accidental replace.
resource "google_compute_global_address" "this" {
  project      = var.project_id
  name         = var.name
  address_type = "EXTERNAL"
  ip_version   = "IPV4"

  lifecycle {
    prevent_destroy = true
  }
}
