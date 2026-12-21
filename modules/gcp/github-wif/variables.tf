variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "pool_id" {
  description = "Workload identity pool ID (cannot be reused for 30 days after deletion)."
  type        = string
  default     = "github"
}

variable "provider_id" {
  description = "Workload identity pool provider ID."
  type        = string
  default     = "github-actions"
}

variable "service_account_id" {
  description = "Account ID of the read-only plan service account."
  type        = string
  default     = "tf-plan"
}

variable "github_owner_id" {
  description = "Numeric GitHub user/org ID that owns the repository."
  type        = string

  validation {
    condition     = can(regex("^[0-9]+$", var.github_owner_id))
    error_message = "github_owner_id must be the numeric ID, not the name."
  }
}

variable "github_repository_id" {
  description = "Numeric GitHub repository ID allowed to use the pool."
  type        = string

  validation {
    condition     = can(regex("^[0-9]+$", var.github_repository_id))
    error_message = "github_repository_id must be the numeric ID, not the name."
  }
}

variable "project_roles" {
  description = "Read-only project roles for the plan service account."
  type        = list(string)
  default = [
    "roles/viewer",                            # read project resources
    "roles/iam.securityReviewer",              # read IAM policies (IAP access)
    "roles/container.viewer",                  # connect to GKE, read non-secret objects
    "roles/serviceusage.serviceUsageConsumer", # use the project as quota project
  ]
}

variable "state_bucket" {
  description = "GCS bucket holding the Terraform state."
  type        = string
}

variable "billing_account" {
  description = "Billing account ID (for reading the budget)."
  type        = string
}
