variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "name" {
  description = "Cluster name."
  type        = string
}

variable "location" {
  description = "Region for the (regional) Autopilot cluster, for example us-central1."
  type        = string
}

variable "release_channel" {
  description = "GKE release channel: RAPID, REGULAR or STABLE."
  type        = string
  default     = "REGULAR"

  validation {
    condition     = contains(["RAPID", "REGULAR", "STABLE"], var.release_channel)
    error_message = "release_channel must be RAPID, REGULAR or STABLE."
  }
}

variable "deletion_protection" {
  description = "Block deletion of the cluster. Set to false and apply before a planned teardown."
  type        = bool
  default     = true
}

variable "labels" {
  description = "GCE resource labels for the cluster (lowercase keys/values)."
  type        = map(string)
  default     = {}
}

variable "enable_dns_endpoint" {
  description = "Allow kubectl/Terraform through the IAM-protected DNS-based control plane endpoint."
  type        = bool
  default     = true
}

variable "enable_ip_endpoints" {
  description = "Keep the IP-based control plane endpoints. Set false after switching clients to the DNS endpoint."
  type        = bool
  default     = true
}
