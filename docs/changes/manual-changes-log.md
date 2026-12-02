# DecProject - manual changes and deviations log

| Date (IST) | Change | Type | Status |
|---|---|---|---|
| 2026-12-02 | gcloud projects create decproject-uk-1201 + billing link (billing account ID kept out of Git) | Bootstrap exception 1 | To be imported into bootstrap Terraform (Module 1.5) |
| 2026-12-02 | GitHub repo decproject created, renamed to decproject-platform, initial direct push to main | Bootstrap exception 2 | To be imported (GitHub provider) and protected (Module 1.3/1.5) |
| 2026-12-02 | storage.googleapis.com enabled manually, then disabled | Deviation (reverted) | Reverted; APIs managed by Terraform from Module 1.5 |
| 2026-12-02 | Lab bucket decproject-uk-1201-tf-lab created by local terraform apply (Module 1.1) | Deviation | Destroyed via terraform import + destroy; local applies stopped |
| 2026-12-02 | Lab state file deleted while bucket existed (orphaned resource) | Deviation (instruction error) | Fixed by import + destroy; rule: never delete state that tracks a real resource |
| 2026-12-02 | Budget decproject-safety-temp (if created in console) | Temporary safety net | Never created (Lab 1.0.3 not done); Terraform budget decproject-monthly is the only budget |
| 2026-12-02 | decproject-platform repo settings (merge rules, labels, milestone, ruleset) set via gh api; repo made public (ADR-0001) | Bootstrap exception 2 | To be imported into Terraform (GitHub provider) in Module 1.5 |
| 2026-12-02 | decproject-boutique and decproject-gitops created (public, empty) | Bootstrap exception 2 | Content arrives via PRs in Phase 2 |
| 2026-12-02 | Fine-grained token decproject-engineer-2026-12 (3 DecProject repos, 90 days) replaces broad gh login | Access change | Rotation tracked; old tokens reviewed later |
| 2026-12-02 | Bootstrap stage 1 (36 resources) applied by operator from branch feat/4-bootstrap before PR #5 merged | Deviation (step order) | Closed: after merge, plan from main = No changes. Guard added: apply only from main |
| 2026-12-02 | Billing link imported into bootstrap Terraform (stage 2); temporary-budget import removed (budget never existed, placeholder ID merged by mistake in PR #6, no change applied) | Takeover + deviation | Closed via fix PR; guard added for placeholder values |
