#!/usr/bin/env bash
# Read-only readiness gate for live worktree lane execution.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
LANE_STATE_FILE="dev-state/worktree-state.md"

one_line() {
    tr '\r\n' '  ' | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//'
}

cd "$ROOT_DIR"

set +e
head_verify_output="$(git rev-parse --verify HEAD 2>&1)"
head_verify_exit_status=$?
worktree_list_output="$(git worktree list --porcelain 2>&1)"
worktree_list_exit_status=$?
set -e

head_verify_output_line="$(printf '%s' "$head_verify_output" | one_line)"
worktree_count="$(printf '%s\n' "$worktree_list_output" | awk '$1 == "worktree" { count++ } END { print count + 0 }')"

if [[ "$head_verify_exit_status" -eq 0 ]]; then
    head_status="ready"
    head_ready_for_worktree="true"
    live_worktree_allowed="requires_explicit_commit_permission"
    live_worktree_blocker="explicit_commit_permission_required"
else
    head_status="blocked_unborn_head"
    head_ready_for_worktree="false"
    live_worktree_allowed="false"
    live_worktree_blocker="unborn_head"
fi

if [[ -f "$LANE_STATE_FILE" ]]; then
    lane_state_file_exists="true"
else
    lane_state_file_exists="false"
fi

echo "worktree-head-readiness: summary"
echo "repo_root=$ROOT_DIR"
echo "head_status=$head_status"
echo "head_ready_for_worktree=$head_ready_for_worktree"
echo "head_verify_exit_status=$head_verify_exit_status"
echo "head_verify_output=$head_verify_output_line"
echo "worktree_list_exit_status=$worktree_list_exit_status"
echo "worktree_count=$worktree_count"
echo "lane_state_file=$LANE_STATE_FILE"
echo "lane_state_file_exists=$lane_state_file_exists"
echo "lane_protocol=claim_merge_cleanup_delete_state"
echo "live_worktree_allowed=$live_worktree_allowed"
echo "live_worktree_blocker=$live_worktree_blocker"
echo "mutation_policy=read_only_no_commits_branches_or_worktrees"
echo "worktree-head-readiness: worktree-list-begin"
printf '%s\n' "$worktree_list_output"
echo "worktree-head-readiness: worktree-list-end"
echo "worktree-head-readiness: read $LANE_STATE_FILE before any lane claim, merge, cleanup, or state deletion."

if [[ "$worktree_list_exit_status" -ne 0 ]]; then
    echo "worktree-head-readiness: git worktree list failed"
    exit 1
fi

if [[ "$lane_state_file_exists" != "true" ]]; then
    echo "worktree-head-readiness: lane state file missing"
    exit 1
fi

