data "google_project" "this" {
  project_id = var.project_id
}

module "services" {
  source     = "../../modules/gcp/project-services"
  project_id = var.project_id
  services = [
    "billingbudgets.googleapis.com",
    "cloudbilling.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "compute.googleapis.com",
    "container.googleapis.com",
    "iam.googleapis.com",
    "iamcredentials.googleapis.com",
    "iap.googleapis.com",
    "serviceusage.googleapis.com",
    "sts.googleapis.com",
  ]
}

module "gke" {
  source     = "../../modules/gcp/gke-autopilot"
  project_id = var.project_id
  name       = var.cluster_name
  location   = var.region
  labels     = var.labels

  enable_dns_endpoint = true
  enable_ip_endpoints = var.control_plane_access == "ip"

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

module "argocd" {
  source = "../../modules/k8s/argocd"

  chart_version      = var.argocd_chart_version
  apps_chart_version = var.argocd_apps_chart_version

  # Same Application that was applied by hand from the GitOps repo
  # (argocd/pos-server-app.yaml). No finalizer: deleting the Application
  # never deletes the running POS.
  applications = {
    pos-server = {
      namespace = "argocd"
      project   = "default"
      source = {
        repoURL        = var.gitops_repo_url
        targetRevision = "main"
        path           = "apps/pos-server"
      }
      destination = {
        server    = "https://kubernetes.default.svc"
        namespace = "pos"
      }
      syncPolicy = {
        automated = {
          enabled  = true
          prune    = true
          selfHeal = true
        }
        syncOptions = ["CreateNamespace=true"]
      }
    }
  }

  depends_on = [module.gke]
}
