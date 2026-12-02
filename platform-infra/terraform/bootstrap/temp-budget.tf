# Stage 2: take over the temporary console budget (Module 1.0) so it can be removed THROUGH CODE in stage 3.
import {
  to = google_billing_budget.temp_safety
  id = "billingAccounts/${var.billing_account_id}/budgets/${var.temp_budget_id}"
}
resource "google_billing_budget" "temp_safety" {
  billing_account = var.billing_account_id
  display_name    = "decproject-safety-temp"
  amount {
    specified_amount {
      currency_code = "INR"
      units         = "1000"
    }
  }
  lifecycle {
    ignore_changes = all # adopted only to be deleted in stage 3; do not modify it
  }
}
