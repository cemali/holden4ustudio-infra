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
