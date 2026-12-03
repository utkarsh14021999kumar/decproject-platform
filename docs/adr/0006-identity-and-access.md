# ADR-0006: Identity and access model (no keys)
- Status: Accepted
- Date: 2026-12-02
## Decision
GitHub Actions authenticates with Workload Identity Federation (OIDC). No service-account keys.
Trust is pinned to numeric IDs (owner 184352890, repository IDs) and, for writers, to environment "dev".
| Identity | Used by | Rights |
|---|---|---|
| dec-tf-plan | PR plans, drift, read-only verification | viewer roles + state read |
| dec-tf-deployer | apply jobs in environment dev | infra admin roles needed for DEV, state write; no projectIamAdmin |
| dec-platform-addons | in-cluster installs (Argo CD) in env dev | container.admin (scoped down later) |
| dec-ci-image-pusher | decproject-boutique main | artifactregistry.writer on one repository |
| dec-dev-app-runtime | pods via GKE Workload Identity | its own secrets only |
Exception: a GitHub App (promotion bot) key for GitHub-to-GitHub writes, stored as an environment secret (main only).
## Consequences
Bootstrap must create the pool, provider and identities once (operator apply, ADR-0010).

## Amendment 1 (2026-12-03, Module 1.9, ticket #20)

`dec-tf-deployer` holds `roles/resourcemanager.projectIamAdmin` **only** through the IAM condition `only-node-roles`:

```
api.getAttribute('iam.googleapis.com/modifiedGrantsByRole', []).hasOnly(['roles/container.defaultNodeServiceAccount','roles/logging.logWriter','roles/monitoring.metricWriter','roles/monitoring.viewer','roles/stackdriver.resourceMetadata.writer'])
```

The deployer can therefore grant at project level only the roles listed in the condition (needed for the GKE node
service account). It cannot grant any other role, including Owner or roles for itself. Where the original text of
this ADR describes the deployer's IAM rights differently, this amendment supersedes it.
