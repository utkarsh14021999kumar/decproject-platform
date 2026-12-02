# Stage 2 (after bootstrap enabled cloudbilling.googleapis.com):
# billing link created by hand in Module 1.0 (bootstrap exception 1) - taken over by code here.
import {
  to = google_billing_project_info.this
  id = var.project_id
}
resource "google_billing_project_info" "this" {
  project         = var.project_id
  billing_account = var.billing_account_id
}
