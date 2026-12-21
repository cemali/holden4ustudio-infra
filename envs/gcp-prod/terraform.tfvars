# Non-secret settings for the GCP production environment.

project_id     = "holden4ustudio-pos-482113"
region         = "us-central1"
cluster_name   = "pos-cluster"
static_ip_name = "pos-ip"

iap_members = [
  "user:holden1473@gmail.com",
]

# Alerts at 50%, 90% and 100% of this amount, plus a forecast warning.
monthly_budget = 50

# Billing account that pays for this project (an ID, not a secret).
billing_account = "01B424-70DD16-A99C80"

# Argo CD (round 2). Bump these deliberately; read the chart changelog first.
argocd_chart_version      = "10.20.9" # Argo CD v3.6.6
argocd_apps_chart_version = "2.0.10"
gitops_repo_url           = "https://github.com/cemali/holden4ustudio-POS-gitops.git"

# Phase 1: "ip" (turns the DNS endpoint on, keeps the IP endpoint).
# Phase 2: "dns" (after `get-credentials --dns-endpoint` works) turns the IP endpoint off.
control_plane_access = "dns"

labels = {
  app        = "pos"
  env        = "prod"
  owner      = "holden4ustudio"
  managed-by = "terraform"
}

# GitHub Actions -> Google Cloud (Workload Identity Federation) for CI plans.
# Numeric IDs (not secrets): curl -s https://api.github.com/repos/cemali/holden4ustudio-infra
github_owner_id      = "1254881"
github_repository_id = "1494659725"
state_bucket         = "holden4ustudio-pos-482113-tfstate"
