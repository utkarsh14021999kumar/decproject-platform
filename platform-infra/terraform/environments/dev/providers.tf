# Labels on every resource that supports them (ADR-0007); each resource adds its own "component".
provider "google" {
  project        = var.project_id
  region         = var.region
  default_labels = local.labels
}
provider "google-beta" {
  project        = var.project_id
  region         = var.region
  default_labels = local.labels
}
