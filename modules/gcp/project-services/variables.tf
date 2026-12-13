variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "services" {
  description = "APIs to enable, for example container.googleapis.com."
  type        = list(string)
}
