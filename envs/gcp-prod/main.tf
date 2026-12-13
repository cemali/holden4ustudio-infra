data "google_project" "this" {
  project_id = var.project_id
}

module "services" {
  source     = "../../modules/gcp/project-services"
  project_id = var.project_id
  services = [
    "billingbudgets.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "compute.googleapis.com",
    "container.googleapis.com",
    "iap.googleapis.com",
    "serviceusage.googleapis.com",
  ]
}

module "gke" {
  source     = "../../modules/gcp/gke-autopilot"
  project_id = var.project_id
  name       = var.cluster_name
  location   = var.region

  depends_on = [module.services]
}

module "pos_ip" {
  source     = "../../modules/gcp/static-ip"
  project_id = var.project_id
  name       = var.static_ip_name

  depends_on = [module.services]
}

module "iap_access" {
  source     = "../../modules/gcp/iap-access"
  project_id = var.project_id
  members    = var.iap_members

  depends_on = [module.services]
}

module "budget" {
  source          = "../../modules/gcp/budget"
  billing_account = var.billing_account
  project_number  = data.google_project.this.number
  display_name    = "${var.project_id} monthly"
  monthly_amount  = var.monthly_budget

  depends_on = [module.services]
}
