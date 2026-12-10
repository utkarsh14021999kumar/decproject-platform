#!/usr/bin/env bash
# Change-set fingerprint of a saved Terraform plan (ADR-0011).
# Usage: tf-fingerprint.sh <tf-dir> <planfile> <changeset-out.json>
#   stdout : SHA-256 over address, actions, import id, planned values and unknown-markers of every change (values never printed)
#   file   : address + actions only (safe to publish); an import shows as action "import" (+ any update it needs)
set -euo pipefail
dir=$1; plan=$2; out=$3
json=$(terraform -chdir="$dir" show -json "$plan")
sel='[.resource_changes[]? | select(.change.actions != ["no-op"] or .change.importing != null)
      | . + {acts: ((if .change.importing != null then ["import"] else [] end) + (.change.actions - ["no-op"]))}]'
jq -S "$sel"' | map({address, actions: .acts}) | sort_by(.address)' <<<"$json" > "$out"
jq -S -c "$sel"' | map({address, actions: .acts, importing: .change.importing, after: .change.after, after_unknown: .change.after_unknown}) | sort_by(.address)' <<<"$json" | sha256sum | cut -d" " -f1
