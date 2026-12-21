variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "region" {
  description = "Default region."
  type        = string
}

variable "cluster_name" {
  description = "GKE Autopilot cluster name."
  type        = string
}

variable "static_ip_name" {
  description = "Global static IP name used by the POS Ingress."
  type        = string
}

variable "iap_members" {
  description = "Principals allowed through IAP to the POS."
  type        = list(string)
}

variable "monthly_budget" {
  description = "Monthly budget amount (billing account currency) for alerts."
  type        = number
}

variable "billing_account" {
  description = "Billing account ID that pays for the project (format XXXXXX-XXXXXX-XXXXXX)."
  type        = string

  validation {
    condition     = can(regex("^[0-9A-F]{6}-[0-9A-F]{6}-[0-9A-F]{6}$", var.billing_account))
    error_message = "billing_account must look like 01B424-70DD16-A99C80 (no billingAccounts/ prefix)."
  }
}

variable "argocd_chart_version" {
  description = "argo-cd Helm chart version."
  type        = string
}

variable "argocd_apps_chart_version" {
  description = "argocd-apps Helm chart version."
  type        = string
}

variable "gitops_repo_url" {
  description = "Git repository Argo CD deploys from."
  type        = string
}

variable "control_plane_access" {
  description = "How Terraform/kubectl reach the cluster API: \"ip\" (legacy public IP endpoint, DNS endpoint also on) or \"dns\" (DNS endpoint only; IP endpoints off)."
  type        = string
  default     = "ip"

  validation {
    condition     = contains(["ip", "dns"], var.control_plane_access)
    error_message = "control_plane_access must be \"ip\" or \"dns\"."
  }
}

variable "labels" {
  description = "Labels applied to the cluster."
  type        = map(string)
}

variable "github_owner_id" {
  description = "Numeric ID of the GitHub account that owns the infra repo."
  type        = string
}

variable "github_repository_id" {
  description = "Numeric ID of the infra repo (the only repo allowed to use WIF)."
  type        = string
}

variable "state_bucket" {
  description = "Terraform state bucket (same as in versions.tf backend)."
  type        = string
}
