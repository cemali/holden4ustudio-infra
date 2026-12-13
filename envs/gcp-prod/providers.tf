provider "google" {
  project = var.project_id
  region  = var.region

  # Some APIs (billing budgets) need a quota project when you use your own
  # user login (application-default credentials). This sends this project.
  user_project_override = true
  billing_project       = var.project_id
}
