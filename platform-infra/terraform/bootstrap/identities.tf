locals {
  service_accounts = {
    plan     = { id = "dec-tf-plan", name = "DecProject Terraform plan (read-only)" }
    deployer = { id = "dec-tf-deployer", name = "DecProject Terraform deployer (env dev only)" }
    addons   = { id = "dec-platform-addons", name = "DecProject in-cluster add-ons (env dev only)" }
    pusher   = { id = "dec-ci-image-pusher", name = "DecProject CI image pusher (boutique main)" }
  }
}
resource "google_service_account" "sa" {
  for_each     = local.service_accounts
  account_id   = each.value.id
  display_name = each.value.name
  depends_on   = [google_project_service.bootstrap]
}
