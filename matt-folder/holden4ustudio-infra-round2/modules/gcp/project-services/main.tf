# Enables Google Cloud APIs for a project.
# disable_on_destroy = false: removing an API from this list (or destroying)
# never switches the API off, which could break running resources.
resource "google_project_service" "this" {
  for_each = toset(var.services)

  project                    = var.project_id
  service                    = each.value
  disable_on_destroy         = false
  disable_dependent_services = false
}
