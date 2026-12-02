# ADR-0001: Repository model and naming
- Status: Accepted
- Date: 2026-12-02
## Context
Infrastructure, application code and deployed state change at different speeds and need different approvers.
## Decision
Three repositories under GitHub owner utkarsh14021999kumar (id 184352890):
- decproject-platform (public - free-plan rulesets need public repos; no secrets, state or tfvars are ever committed): Terraform, pipelines, policies, ADRs, runbooks.
- decproject-boutique (public): Online Boutique v0.10.7 source and CI (public for SonarCloud free tier).
- decproject-gitops (public): Kustomize desired state for DEV; no secrets.
Names: lowercase kebab-case, prefix "decproject-".
## Alternatives considered
Monorepo (rejected: one blast radius, mixed approvals). Two repos (rejected: deployments hidden in code changes).
## Consequences
Cross-repo automation needs scoped identities (image pusher, promotion bot). Clear audit trail per concern.
