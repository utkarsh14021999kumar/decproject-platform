import {
  to = github_repository.platform
  id = "decproject-platform"
}
resource "github_repository" "platform" {
  name                                    = "decproject-platform"
  description                             = "DecProject platform: Terraform, pipelines, policies, ADRs"
  visibility                              = "public"
  has_issues                              = true
  has_projects                            = true
  ignore_vulnerability_alerts_during_read = false
  allow_merge_commit                      = false
  allow_rebase_merge                      = false
  allow_squash_merge                      = true
  allow_auto_merge                        = true
  delete_branch_on_merge                  = true
  squash_merge_commit_title               = "PR_TITLE"
  squash_merge_commit_message             = "PR_BODY"
  lifecycle {
    prevent_destroy = true
  }
}
