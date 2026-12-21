output "cluster_name" {
  value = module.gke.name
}

output "get_credentials_command" {
  value = module.gke.get_credentials_command
}

output "pos_ip_address" {
  description = "Point the GoDaddy A record for pos.holden4ustudiocloud.com here."
  value       = module.pos_ip.address
}

output "iap_members" {
  value = module.iap_access.members
}

output "enabled_services" {
  value = module.services.enabled_services
}

output "argocd_ui" {
  value = module.argocd.ui_command
}

output "argocd_initial_password_command" {
  value = module.argocd.initial_password_command
}

output "control_plane_dns_endpoint" {
  value = module.gke.dns_endpoint
}

output "ci_workload_identity_provider" {
  value = module.github_wif.workload_identity_provider
}

output "ci_service_account" {
  value = module.github_wif.service_account_email
}
