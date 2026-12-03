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
## Amendment 1 (2026-12-03, #13) - provider and module versions per root
- Rule: pin exact versions; a version must be at least 14 days old when adopted.
- environments/dev: google and google-beta 8.12.0, kubernetes 3.5.0, random 3.9.1.
  Modules: network 18.3.1, cloud-router 9.1.0, kubernetes-engine//modules/private-cluster 47.0.0,
  GoogleCloudPlatform/artifact-registry 0.9.0 (the current GKE module requires google >= 7.39).
- bootstrap stays on google 6.50.0, github root on integrations/github 6.13.0 (each root has its own lock file);
  bootstrap moves to 8.x in a dedicated PR, one major version at a time.
