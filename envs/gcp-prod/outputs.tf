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
