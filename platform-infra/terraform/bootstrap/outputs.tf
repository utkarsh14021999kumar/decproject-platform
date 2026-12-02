output "wif_provider" {
  description = "GitHub variable GCP_WIF_PROVIDER"
  value       = google_iam_workload_identity_pool_provider.github.name
}
output "service_accounts" {
  description = "GitHub variables GCP_*_SA"
  value       = { for k, v in google_service_account.sa : k => v.email }
}
output "state_bucket" {
  value = google_storage_bucket.tfstate.name
}
