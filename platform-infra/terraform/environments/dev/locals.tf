locals {
  labels = {
    project     = "decproject"
    environment = "dev"
    managed_by  = "terraform"
    owner       = "utkarsh"
  }
  name           = var.prefix
  subnet         = "${var.prefix}-subnet"
  pods_range     = "${var.prefix}-pods"
  services_range = "${var.prefix}-services"
  # Emails built as strings so they are known at plan time (module for_each keys).
  node_sa    = "${var.prefix}-gke-node"
  node_email = "${var.prefix}-gke-node@${var.project_id}.iam.gserviceaccount.com"
  app_sa     = "${var.prefix}-app-runtime"
  boot       = data.terraform_remote_state.bootstrap.outputs
}
