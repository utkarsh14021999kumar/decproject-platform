# ADR-0011: DEV apply flow and plan handoff in a public repository

- Status: Accepted (2026-12-03)
- Module: 1.9 - Ticket: #20
- Related: ADR-0001 (public repository), ADR-0006 (identities), ADR-0007 (Terraform conventions), ADR-0010 (bootstrap exceptions)

## Context
DEV is deployed only by the pipeline. The reviewer must approve exactly what will be applied.
The repository is public: workflow artifacts can be downloaded by any signed-in GitHub user.
A binary Terraform plan stores planned values and data-source results unmasked, including sensitive values.
DEV holds no secrets today, but later modules will (the deployer already holds secretmanager.admin).

## Decision
1. Binary plan files are never uploaded as artifacts (PR and apply pipelines). Only the text plan
   (sensitive values masked) and the address/action change set are published.
2. Apply flow (`.github/workflows/terraform-apply-dev.yml`), from `main` only:
   1. Plan as `dec-tf-plan` (read-only, no state lock). Compute a fingerprint: SHA-256 over address,
      actions, planned values and unknown-markers of every non-no-op change (`.github/scripts/tf-fingerprint.sh`).
      Fingerprint and change list are shown in the run summary for review.
   2. Approval: environment `dev` (one required reviewer, main only).
   3. Apply as `dec-tf-deployer`: re-plan with the state lock, recompute the fingerprint.
      Different -> fail, nothing applied. Identical -> apply that saved plan file.
   4. Verify as `dec-tf-plan` (read-only): cluster and node pools RUNNING, registry present.
3. Concurrency group `terraform-dev`, never cancelled in progress.

## Alternatives considered
- Upload the binary plan artifact - rejected: public exposure of unmasked values.
- Encrypt the artifact with a repository secret - rejected for now: adds a secret to rotate and protect.
- Private GCS bucket for plan files, writable by the plan identity - viable; gives the plan identity
  write access. Revisit for UAT/PROD (Phase 2+).

## Consequences
- No plan data leaves GCP and the runner; the approver sees the exact change set.
- The deployer plans a second time (about one extra minute).
- Any change between review and approval (manual drift, another run) fails the apply safely; re-run and re-review.
- GitHub keeps only one pending run per concurrency group: a newer run replaces an older waiting one.

## Amendment 1 (2026-12-10, Module 1.9, ticket #20): everything after approval is automatic

Human touchpoints in DEV delivery are exactly:
1. Write code on a branch, commit, push, open the PR.
2. Read the PR plan comment; merge when the required checks pass.
3. Review the run's plan summary; approve (or reject) environment `dev`.
4. Read the result: run summary, PR record comment, or an automatically opened issue.

Everything else runs in workflows:
- PR (`terraform-pr.yml`): change set including imports, and fingerprint stability (two plans, same fingerprint).
- Apply run (`terraform-apply-dev.yml`): 3 Verify (ADR-0008 settings, node pools, node VMs, registry),
  4 Converge (a fresh plan must show No changes), 5 Record (result commented on the merged PR),
  X Diagnose (on failure: state vs. cloud inventory plus runbook in a `[deploy-failure]` issue).
- Daily drift detection (`terraform-drift-dev.yml`): one `[drift] DEV` issue, closed automatically when clean.

Operator terminal use is limited to the ADR-0010 bootstrap exceptions. The local plans and gcloud checks used
earlier in Module 1.9 are retired. A failed apply job is never re-run; a fresh run is reviewed and approved.

Lessons: P-DEC-10 (API enablement propagates after Terraform reports it done: first apply in a new project can
fail with SERVICE_DISABLED); P-DEC-11 (a create whose operation poll fails can leave an orphan in the cloud that is
not in state; adopt it with an `import` block via PR). Follow-up for UAT/PROD: enable APIs in an earlier layer.

## Amendment 2 (2026-12-10, Module 1.9, ticket #20): plans expire after 4 hours

Run 47039434879 was started on 2026-12-03 and approved on 2026-12-10. The fingerprint matched (nothing had
changed on main), but the reviewed plan described a week-old world and the apply failed with 409 on the VPC
(no resource changed). Lesson P-DEC-12: a review goes stale. The apply job now refuses any plan made more than
4 hours before approval, before authenticating; the approver starts a fresh run instead. Stale runs are
rejected in the review dialog, never approved.
