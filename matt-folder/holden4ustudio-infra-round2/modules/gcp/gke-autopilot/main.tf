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

  release_channel {
    channel = var.release_channel
  }

  lifecycle {
    prevent_destroy = true
  }
}
