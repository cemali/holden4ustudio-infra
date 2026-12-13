variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "members" {
  description = "Principals allowed through IAP, for example user:you@gmail.com or group:team@example.com."
  type        = list(string)

  validation {
    condition     = alltrue([for m in var.members : can(regex("^(user|group|serviceAccount|domain):", m))])
    error_message = "Each member must start with user:, group:, serviceAccount: or domain:."
  }
}
