#!/usr/bin/env bash
# Read-only preflight for claiming a worktree/subagent lane.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
LANE_STATE_FILE="${FRASTRUCTURE_LANE_STATE_FILE:-dev-state/worktree-state.md}"
CONSISTENCY_HELPER="$SCRIPT_DIR/worktree-lane-state-consistency.sh"

field_value() {
    local field_name="$1"
    awk -F= -v key="$field_name" '
        $1 == key {
            value = substr($0, length(key) + 2)
            gsub(/\r$/, "", value)
            gsub(/^[ \t]+|[ \t]+$/, "", value)
            print value
            found = 1
            exit
        }
        END {
            if (!found) {
                print "missing"
            }
        }
    '
}

declared_value_from_state() {
    local label="$1"
    local file="$2"
    awk -F': *' -v key="$label" '
        $1 == key {
            value = $2
            gsub(/\r$/, "", value)
            gsub(/^[ \t]+|[ \t]+$/, "", value)
            print value
            found = 1
            exit
        }
        END {
            if (!found) {
                print "missing"
            }
        }
    ' "$file"
}

is_uint() {
    [[ "$1" =~ ^[0-9]+$ ]]
}

cd "$ROOT_DIR"

set +e
consistency_output="$(FRASTRUCTURE_LANE_STATE_FILE="$LANE_STATE_FILE" bash "$CONSISTENCY_HELPER" 2>&1)"
consistency_exit_status=$?
set -e

if [[ "$consistency_exit_status" -eq 0 ]]; then
    consistency_check_status="pass"
else
    consistency_check_status="fail"
fi

declared_active_lane_count="$(printf '%s\n' "$consistency_output" | field_value "declared_active_lane_count")"
table_active_lane_count="$(printf '%s\n' "$consistency_output" | field_value "table_active_lane_count")"
placeholder_row_count="$(printf '%s\n' "$consistency_output" | field_value "placeholder_row_count")"
head_status="$(printf '%s\n' "$consistency_output" | field_value "head_status")"
head_verify_exit_status="$(printf '%s\n' "$consistency_output" | field_value "head_verify_exit_status")"
git_worktree_count="$(printf '%s\n' "$consistency_output" | field_value "git_worktree_count")"
git_worktree_main_only="$(printf '%s\n' "$consistency_output" | field_value "git_worktree_main_only")"

if [[ -f "$LANE_STATE_FILE" ]]; then
    lane_state_file_exists="true"
    maximum_active_lanes="$(declared_value_from_state "Maximum active lanes" "$LANE_STATE_FILE")"
else
    lane_state_file_exists="false"
    maximum_active_lanes="missing"
fi

if is_uint "$declared_active_lane_count" && is_uint "$maximum_active_lanes"; then
    if (( declared_active_lane_count <= maximum_active_lanes )); then
        remaining_lane_capacity=$((maximum_active_lanes - declared_active_lane_count))
    else
        remaining_lane_capacity=0
    fi
else
    remaining_lane_capacity="unknown"
fi

if is_uint "$remaining_lane_capacity" && (( remaining_lane_capacity > 0 )); then
    lane_capacity_available="true"
else
    lane_capacity_available="false"
fi

subagent_only_lane_claim_ready="false"
subagent_only_lane_claim_blocker="consistency_check_failed"
if [[ "$consistency_check_status" == "pass" ]]; then
    if [[ "$lane_capacity_available" == "true" ]]; then
        subagent_only_lane_claim_ready="true"
        subagent_only_lane_claim_blocker="none"
    else
        subagent_only_lane_claim_blocker="capacity_full"
    fi
fi

if [[ "$head_status" == "ready" ]]; then
    head_ready_for_worktree="true"
else
    head_ready_for_worktree="false"
fi

git_worktree_lane_claim_ready="false"
git_worktree_lane_claim_blocker="consistency_check_failed"
if [[ "$consistency_check_status" == "pass" ]]; then
    if [[ "$lane_capacity_available" != "true" ]]; then
        git_worktree_lane_claim_blocker="capacity_full"
    elif [[ "$head_ready_for_worktree" != "true" ]]; then
        git_worktree_lane_claim_blocker="unborn_head"
    else
        git_worktree_lane_claim_blocker="explicit_commit_permission_required"
    fi
fi

echo "worktree-lane-claim-preflight: consistency-output-begin"
printf '%s\n' "$consistency_output"
echo "worktree-lane-claim-preflight: consistency-output-end"
echo "worktree-lane-claim-preflight: summary"
echo "repo_root=$ROOT_DIR"
echo "lane_state_file=$LANE_STATE_FILE"
echo "lane_state_file_exists=$lane_state_file_exists"
echo "consistency_check_status=$consistency_check_status"
echo "consistency_check_exit_status=$consistency_exit_status"
echo "declared_active_lane_count=$declared_active_lane_count"
echo "table_active_lane_count=$table_active_lane_count"
echo "placeholder_row_count=$placeholder_row_count"
echo "maximum_active_lanes=$maximum_active_lanes"
echo "remaining_lane_capacity=$remaining_lane_capacity"
echo "lane_capacity_available=$lane_capacity_available"
echo "subagent_only_lane_claim_ready=$subagent_only_lane_claim_ready"
echo "subagent_only_lane_claim_blocker=$subagent_only_lane_claim_blocker"
echo "head_status=$head_status"
echo "head_ready_for_worktree=$head_ready_for_worktree"
echo "head_verify_exit_status=$head_verify_exit_status"
echo "git_worktree_count=$git_worktree_count"
echo "git_worktree_main_only=$git_worktree_main_only"
echo "git_worktree_lane_claim_ready=$git_worktree_lane_claim_ready"
echo "git_worktree_lane_claim_blocker=$git_worktree_lane_claim_blocker"
echo "lane_state_claim_created=false"
echo "mutation_policy=read_only_no_commits_branches_worktrees_or_lane_claims"

if [[ "$consistency_check_status" != "pass" ]]; then
    echo "worktree-lane-claim-preflight: consistency check failed"
    exit 1
fi

echo "worktree-lane-claim-preflight: PASS claim readiness reported without mutating lane state"
