# Grants "IAP-secured Web App User" on all IAP-protected web apps in the project.
# google_iap_web_iam_member is additive: it never removes grants made elsewhere.
resource "google_iap_web_iam_member" "this" {
  for_each = toset(var.members)

  project = var.project_id
  role    = "roles/iap.httpsResourceAccessor"
  member  = each.value
}
