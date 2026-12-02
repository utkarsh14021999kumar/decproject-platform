# Operator runs bootstrap with their own short-lived gcloud token (no keys).
# billing_project + user_project_override: APIs like Billing Budgets need a quota project.
provider "google" {
  project               = var.project_id
  region                = var.region
  billing_project       = var.project_id
  user_project_override = true
}
