output "enabled_services" {
  description = "APIs managed by this module."
  value       = sort([for s in google_project_service.this : s.service])
}
