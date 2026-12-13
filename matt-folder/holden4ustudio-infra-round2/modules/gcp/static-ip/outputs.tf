output "name" {
  description = "Address name."
  value       = google_compute_global_address.this.name
}

output "address" {
  description = "The reserved IP address (use it for the DNS A record)."
  value       = google_compute_global_address.this.address
}
