#!/usr/bin/env bash
set -euo pipefail
# Explicit repository arguments only; existing GitHub CLI authorization.
# Recover transient runner failures, not cancelled or deliberately disabled jobs.
for repo in "$@"; do
  [[ "$repo" == s-os-agency/* ]] || continue
  gh run list --repo "$repo" --status failure --limit 20 --json databaseId,workflowName,attempt,updatedAt,event |
    jq -r '.[] | select(.attempt == 1 and .event == "schedule") | select((now - (.updatedAt | fromdateiso8601)) < 900) | .databaseId' |
    while read -r run; do
      [[ -n "$run" ]] || continue
      jobs=$(gh api "repos/$repo/actions/runs/$run/jobs" --paginate)
      if jq -e '.jobs | any(.conclusion == "failure" and (.steps | length == 0))' <<< "$jobs" >/dev/null; then
        gh run rerun "$run" --failed --repo "$repo"
      fi
    done
done
