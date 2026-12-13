variable "namespace" {
  description = "Namespace for Argo CD."
  type        = string
  default     = "argocd"
}

variable "chart_version" {
  description = "argo-cd Helm chart version (pin it; see artifacthub.io/packages/helm/argo/argo-cd)."
  type        = string
}

variable "apps_chart_version" {
  description = "argocd-apps Helm chart version used to create Applications."
  type        = string
}

variable "enable_dex" {
  description = "Run Dex (SSO for the Argo CD UI)."
  type        = bool
  default     = false
}

variable "enable_notifications" {
  description = "Run the notifications controller."
  type        = bool
  default     = false
}

variable "extra_values" {
  description = "Extra values files (YAML strings) merged after the module defaults."
  type        = list(string)
  default     = []
}

variable "applications" {
  description = "Argo CD Applications, as a map keyed by app name (argocd-apps chart format)."
  type        = any
  default     = {}
}
