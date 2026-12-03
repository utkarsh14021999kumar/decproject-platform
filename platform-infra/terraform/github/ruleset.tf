import {
  to = github_repository_ruleset.protect_main
  id = "decproject-platform:28532039"
}
resource "github_repository_ruleset" "protect_main" {
  name        = "protect-main"
  repository  = github_repository.platform.name
  target      = "branch"
  enforcement = "active"
  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }
  rules {
    deletion                = true
    non_fast_forward        = true
    required_linear_history = true
    pull_request {
      required_approving_review_count   = 0
      dismiss_stale_reviews_on_push     = true
      require_code_owner_review         = false
      require_last_push_approval        = false
      required_review_thread_resolution = true
    }
    required_status_checks {
      strict_required_status_checks_policy = false
      required_check {
        context        = "Lint (actionlint, fmt, validate, TFLint)"
        integration_id = 15368 # GitHub Actions
      }
      required_check {
        context        = "Security scan (Checkov, Gitleaks)"
        integration_id = 15368 # GitHub Actions
      }
      required_check {
        context        = "Plan DEV (read-only identity)"
        integration_id = 15368 # GitHub Actions
      }
    }
  }
}
