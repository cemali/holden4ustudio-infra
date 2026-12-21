# Keyless GitHub Actions -> Google Cloud (Workload Identity Federation).
# Each run gets a short-lived token; no service account key exists anywhere.
# Only workflows in ONE repository (matched by numeric IDs, which cannot be
# re-registered by someone else, unlike names) can use this pool.

resource "google_iam_workload_identity_pool" "this" {
  project                   = var.project_id
  workload_identity_pool_id = var.pool_id
  display_name              = "GitHub Actions"
  description               = "Keyless access for GitHub Actions (Terraform managed)"
}

resource "google_iam_workload_identity_pool_provider" "github" {
  project                            = var.project_id
  workload_identity_pool_id          = google_iam_workload_identity_pool.this.workload_identity_pool_id
  workload_identity_pool_provider_id = var.provider_id
  display_name                       = "GitHub OIDC"

  attribute_mapping = {
    "google.subject"                = "assertion.sub"
    "attribute.repository"          = "assertion.repository"
    "attribute.repository_id"       = "assertion.repository_id"
    "attribute.repository_owner_id" = "assertion.repository_owner_id"
    "attribute.ref"                 = "assertion.ref"
    "attribute.event_name"          = "assertion.event_name"
  }

  # Reject every token that is not from this owner AND this repository.
  attribute_condition = "assertion.repository_owner_id == '${var.github_owner_id}' && assertion.repository_id == '${var.github_repository_id}'"

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}

# Read-only identity that the plan workflow impersonates.
resource "google_service_account" "plan" {
  project      = var.project_id
  account_id   = var.service_account_id
  display_name = "Terraform plan (GitHub Actions, read-only)"
}

# Only tokens from the allowed repository may act as the service account.
resource "google_service_account_iam_member" "wif_user" {
  service_account_id = google_service_account.plan.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.this.name}/attribute.repository_id/${var.github_repository_id}"
}

# Read-only roles on the project (no write, no secret values).
resource "google_project_iam_member" "plan" {
  for_each = toset(var.project_roles)

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.plan.email}"
}

# Read the Terraform state (plan runs with -lock=false, so no write needed).
resource "google_storage_bucket_iam_member" "state_reader" {
  bucket = var.state_bucket
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${google_service_account.plan.email}"
}

# Read the billing budget.
resource "google_billing_account_iam_member" "budget_reader" {
  billing_account_id = var.billing_account
  role               = "roles/billing.viewer"
  member             = "serviceAccount:${google_service_account.plan.email}"
}
