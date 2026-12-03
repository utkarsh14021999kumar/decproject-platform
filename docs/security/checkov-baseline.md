# Checkov baseline review (#15)

The file platform-infra/terraform/.checkov.baseline lists findings that existed when the PR pipeline was introduced.
CI fails on any finding NOT in the baseline. Each accepted finding has an owner decision below.

| Check | Resource | Decision | Follow-up |
|---|---|---|---|
| CKV_GCP_117 | bootstrap: dec-tf-plan has roles/viewer | Accept temporarily | #17 - granular viewer roles |
| CKV_GCP_62 | bootstrap: state bucket without access logs | Accept temporarily | #17 - access-log bucket |
| CKV_GCP_49 | bootstrap: deployer has iam.serviceAccountAdmin | Accepted risk (needs to create node/runtime SAs) | #17 - custom role |
| CKV_GCP_125 | bootstrap: WIF provider condition | False positive - condition pins immutable owner and repo IDs (stronger than names) | none |
| CKV_GIT_1 | github: repository is public | Accepted - ADR-0001 (rulesets on Free plan); no secrets in Git | none |
| CKV_TF_1 x4 | dev: registry modules pinned by exact version, not commit hash | Accepted risk - exact versions + 14-day rule (ADR-0007) | review in 1.10 |

Rule: removing a finding from the baseline happens in the PR that fixes it. Adding to the baseline needs a reviewed PR with a row here.
