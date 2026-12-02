# ADR-0007: Terraform conventions
- Status: Accepted
- Date: 2026-12-02
## Decision
- Terraform = 1.17.1, hashicorp/google = 6.50.0, lock files committed, CI uses -lockfile=readonly.
- Layout: platform-infra/terraform/{bootstrap, modules, environments/<env>}.
- Google official modules (terraform-google-modules) pinned to exact versions; one in-house module for learning.
- Standard files: versions.tf providers.tf variables.tf main.tf outputs.tf (+ one file per concern in env roots).
- Labels on every resource: project, environment, managed_by=terraform, owner.
- Safety: deletion protection on clusters, lifecycle ignore_changes for fields that legitimately drift
  (node pool initial_node_count), moved blocks for refactors, policy checks block destroy/replace of protected types.
- Applies only through pipelines with a saved plan; never locally.
## Consequences
Upgrades of providers and modules are deliberate PRs (Dependabot proposes them).
