resource "google_project_service" "dev" {
  for_each           = toset(["compute.googleapis.com", "container.googleapis.com", "artifactregistry.googleapis.com"])
  project            = var.project_id
  service            = each.value
  disable_on_destroy = false
}
