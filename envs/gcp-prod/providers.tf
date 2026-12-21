provider "google" {
  project = var.project_id
  region  = var.region

  # Some APIs (billing budgets) need a quota project when you use your own
  # user login (application-default credentials). This sends this project.
  user_project_override = true
  billing_project       = var.project_id
}

# Short-lived access token for your Google login, used to talk to the cluster.
data "google_client_config" "current" {}

# Helm provider v3 syntax: kubernetes is an object (kubernetes = { ... }).
# "ip":  public IP endpoint, verified with the cluster's own CA certificate.
# "dns": DNS-based endpoint (uid.<region>.gke.goog) with a publicly trusted
#        Google certificate, so no cluster CA is passed.
locals {
  use_dns_endpoint = var.control_plane_access == "dns"
}

provider "helm" {
  kubernetes = {
    host                   = local.use_dns_endpoint ? "https://${module.gke.dns_endpoint}" : "https://${module.gke.endpoint}"
    token                  = data.google_client_config.current.access_token
    cluster_ca_certificate = local.use_dns_endpoint ? null : base64decode(module.gke.cluster_ca_certificate)
  }
}

# Same connection as the helm provider; used for the CI read-only RBAC.
provider "kubernetes" {
  host                   = local.use_dns_endpoint ? "https://${module.gke.dns_endpoint}" : "https://${module.gke.endpoint}"
  token                  = data.google_client_config.current.access_token
  cluster_ca_certificate = local.use_dns_endpoint ? null : base64decode(module.gke.cluster_ca_certificate)
}
