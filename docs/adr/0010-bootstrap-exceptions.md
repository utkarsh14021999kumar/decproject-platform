# ADR-0010: Bootstrap exceptions and change logging
- Status: Accepted
- Date: 2026-12-02
## Decision
Only three actions may happen outside pipelines, each logged in docs/changes/manual-changes-log.md:
1. Creating the GCP project and linking billing (later imported into bootstrap Terraform).
2. Creating the decproject-platform repository (later imported/managed by Terraform).
3. One operator apply of platform-infra/terraform/bootstrap (identities, WIF, state bucket, budgets).
Everything else goes through PR and pipeline. Any deviation is logged with its correction.
## Consequences
A transparent audit trail; manual work is the exception, never the norm.
