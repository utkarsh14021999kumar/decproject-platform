# Monthly budget: alerts at INR 500 / 1000 / 2000 and on forecast to exceed (ADR-0004).
# No all_updates_rule: Google then emails billing account admins/users at each threshold (default).
# The billing LINK is imported in a follow-up PR (stage 2) once cloudbilling.googleapis.com is enabled.
resource "google_billing_budget" "monthly" {
  billing_account = var.billing_account_id
  display_name    = "decproject-monthly"
  budget_filter {
    projects = ["projects/${var.project_number}"]
  }
  amount {
    specified_amount {
      currency_code = "INR"
      units         = "2000"
    }
  }
  threshold_rules {
    threshold_percent = 0.25
  }
  threshold_rules {
    threshold_percent = 0.5
  }
  threshold_rules {
    threshold_percent = 1.0
  }
  threshold_rules {
    threshold_percent = 1.0
    spend_basis       = "FORECASTED_SPEND"
  }
  depends_on = [google_project_service.bootstrap]
}
