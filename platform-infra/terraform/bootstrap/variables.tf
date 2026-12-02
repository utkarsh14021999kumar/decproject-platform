variable "project_id" {
  type    = string
  default = "decproject-uk-1201"
}
variable "project_number" {
  type    = string
  default = "677876101465"
}
variable "region" {
  type    = string
  default = "asia-south1"
}
variable "billing_account_id" {
  description = "Billing account ID - supplied via TF_VAR_billing_account_id, never committed"
  type        = string
}
variable "github_owner_id" {
  description = "Numeric GitHub owner ID (immutable) - utkarsh14021999kumar"
  type        = string
  default     = "184352890"
}
variable "repo_ids" {
  description = "Numeric GitHub repository IDs (ADR-0001)"
  type        = map(string)
  default = {
    platform = "1480092326"
    boutique = "1480119581"
    gitops   = "1480119668"
  }
}
variable "temp_budget_id" {
  description = "ID of the temporary console budget (Module 1.0) - imported in stage 2, destroyed in stage 3"
  type        = string
}
