# ADR-0009: Application and delivery model
- Status: Accepted
- Date: 2026-12-02
## Decision
Application: Google Online Boutique (GoogleCloudPlatform/microservices-demo) pinned to v0.10.7.
CI: tests, SonarCloud, Gitleaks, Trivy (CRITICAL with fix fails), SBOM, push by digest from main only.
Registry dec-dev-docker with immutable tags and retention (dry run first).
CD: Argo CD in-cluster, app-of-apps, reads decproject-gitops; images referenced by digest only.
Promotion: GitHub App bot opens digest PRs in decproject-gitops; rollback = git revert PR.
Ingress: Gateway API with a Terraform-managed static IP; HTTP in DEV, TLS in a later phase.
