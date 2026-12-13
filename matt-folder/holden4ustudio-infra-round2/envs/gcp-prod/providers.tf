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
provider "helm" {
  kubernetes = {
    host                   = "https://${module.gke.endpoint}"
    token                  = data.google_client_config.current.access_token
    cluster_ca_certificate = base64decode(module.gke.cluster_ca_certificate)
  }
}
