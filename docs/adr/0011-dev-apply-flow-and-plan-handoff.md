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
