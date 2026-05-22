#!/usr/bin/env bash
# Deterministic transaction helper for worktree/subagent lane ledger claims.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
LANE_STATE_FILE="${FRASTRUCTURE_LANE_STATE_FILE:-dev-state/worktree-state.md}"
PREFLIGHT_HELPER="$SCRIPT_DIR/worktree-lane-claim-preflight.sh"
CONSISTENCY_HELPER="$SCRIPT_DIR/worktree-lane-state-consistency.sh"

usage() {
    cat <<'USAGE'
Usage:
  worktree-lane-claim-helper.sh claim --lane-id ID --owner OWNER --prd PATH --slice SLICE --owned-files FILES [options]
  worktree-lane-claim-helper.sh release --lane-id ID [options]

Options:
  --branch VALUE
  --worktree-path VALUE
  --started-at VALUE
  --last-update VALUE
  --merge-target VALUE
  --cleanup-status VALUE
USAGE
}

one_line() {
    tr '\r\n' '  ' | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//'
}

field_value() {
    local field_name="$1"
    awk -F= -v key="$field_name" '
        $1 == key {
            print substr($0, length(key) + 2)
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

declared_active_lane_count() {
    awk -F': *' '
        /^Active lane count:/ {
            print $2
            found = 1
            exit
        }
        END {
            if (!found) {
                print "missing"
            }
        }
    ' "$1"
}

lane_id_exists() {
    local lane_id="$1"
    awk -F'|' -v wanted="$lane_id" '
        function trim(value) {
            gsub(/^[ \t]+|[ \t]+$/, "", value)
            return value
        }
        /^## Required Lane Fields[[:space:]]*$/ {
            in_table = 1
            next
        }
        in_table && /^## / {
            in_table = 0
        }
        in_table && /\|/ {
            id = trim($1)
            if (id == wanted) {
                found = 1
                exit
            }
        }
        END {
            exit found ? 0 : 1
        }
    ' "$LANE_STATE_FILE"
}

active_lane_id_exists() {
    local lane_id="$1"
    awk -F'|' -v wanted="$lane_id" '
        function trim(value) {
            gsub(/^[ \t]+|[ \t]+$/, "", value)
            return value
        }
        function is_active_status(value) {
            return value == "claimed" ||
                value == "worktree_created" ||
                value == "subagent_running" ||
                value == "ready_to_merge" ||
                value == "merging" ||
                value == "cleanup_pending" ||
                value == "blocked"
        }
        /^## Required Lane Fields[[:space:]]*$/ {
            in_table = 1
            next
        }
        in_table && /^## / {
            in_table = 0
        }
        in_table && /\|/ {
            id = trim($1)
            status = trim($8)
            if (id == wanted && is_active_status(status)) {
                found = 1
                exit
            }
        }
        END {
            exit found ? 0 : 1
        }
    ' "$LANE_STATE_FILE"
}

reject_field_with_pipe() {
    local label="$1"
    local value="$2"
    if [[ "$value" == *"|"* ]]; then
        echo "worktree-lane-claim-helper: $label must not contain a Markdown table pipe"
        exit 2
    fi
}

require_value() {
    local label="$1"
    local value="$2"
    if [[ -z "$value" ]]; then
        echo "worktree-lane-claim-helper: missing required $label"
        usage
        exit 2
    fi
}

safe_replace_state_file() {
    local tmp_file="$1"
    mv "$tmp_file" "$LANE_STATE_FILE"
}

rewrite_for_claim() {
    local row="$1"
    local new_count="$2"
    local tmp_file
    tmp_file="$(mktemp)"

    awk -v row="$row" -v new_count="$new_count" '
        /^Active lane count:/ {
            print "Active lane count: " new_count
            next
        }
        /^## Required Lane Fields[[:space:]]*$/ {
            in_table = 1
            print
            next
        }
        in_table && /^## / {
            if (!inserted) {
                print row
                inserted = 1
            }
            in_table = 0
            print
            next
        }
        in_table && /\|/ {
            raw = $0
            split(raw, columns, "|")
            lane_id = columns[1]
            gsub(/^[ \t]+|[ \t]+$/, "", lane_id)

            if (lane_id == "_none_") {
                if (!inserted) {
                    print row
                    inserted = 1
                }
                next
            }

            print
            next
        }
        {
            print
        }
        END {
            if (in_table && !inserted) {
                print row
            }
        }
    ' "$LANE_STATE_FILE" > "$tmp_file"

    safe_replace_state_file "$tmp_file"
}

rewrite_for_release() {
    local lane_id="$1"
    local new_count="$2"
    local last_update="$3"
    local cleanup_status="$4"
    local tmp_file
    tmp_file="$(mktemp)"

    awk -F'|' -v OFS=' | ' \
        -v wanted="$lane_id" \
        -v new_count="$new_count" \
        -v last_update="$last_update" \
        -v cleanup_status="$cleanup_status" '
        function trim(value) {
            gsub(/^[ \t]+|[ \t]+$/, "", value)
            return value
        }
        function is_active_status(value) {
            return value == "claimed" ||
                value == "worktree_created" ||
                value == "subagent_running" ||
                value == "ready_to_merge" ||
                value == "merging" ||
                value == "cleanup_pending" ||
                value == "blocked"
        }
        /^Active lane count:/ {
            print "Active lane count: " new_count
            next
        }
        /^## Required Lane Fields[[:space:]]*$/ {
            in_table = 1
            print
            next
        }
        in_table && /^## / {
            in_table = 0
            print
            next
        }
        in_table && /\|/ {
            lane_id = trim($1)
            status = trim($8)

            if (lane_id == wanted && is_active_status(status)) {
                for (i = 1; i <= NF; i++) {
                    fields[i] = trim($i)
                }
                fields[8] = "archived"
                fields[10] = last_update
                fields[12] = cleanup_status
                print fields[1], fields[2], fields[3], fields[4], fields[5], fields[6], fields[7], fields[8], fields[9], fields[10], fields[11], fields[12]
                changed = 1
                next
            }
        }
        {
            print
        }
        END {
            if (!changed) {
                exit 1
            }
        }
    ' "$LANE_STATE_FILE" > "$tmp_file"

    safe_replace_state_file "$tmp_file"
}

run_consistency() {
    FRASTRUCTURE_LANE_STATE_FILE="$LANE_STATE_FILE" bash "$CONSISTENCY_HELPER"
}

run_preflight() {
    FRASTRUCTURE_LANE_STATE_FILE="$LANE_STATE_FILE" bash "$PREFLIGHT_HELPER"
}

ACTION="${1:-}"
if [[ -z "$ACTION" ]]; then
    usage
    exit 2
fi
shift

lane_id=""
owner=""
prd=""
slice=""
owned_files=""
branch=""
worktree_path="_none_"
started_at="$(date +%F)"
last_update="$(date +%F)"
merge_target="master"
cleanup_status="not_created"

while [[ "$#" -gt 0 ]]; do
    case "$1" in
        --lane-id)
            lane_id="${2:-}"
            shift 2
            ;;
        --owner)
            owner="${2:-}"
            shift 2
            ;;
        --prd)
            prd="${2:-}"
            shift 2
            ;;
        --slice)
            slice="${2:-}"
            shift 2
            ;;
        --owned-files)
            owned_files="${2:-}"
            shift 2
            ;;
        --branch)
            branch="${2:-}"
            shift 2
            ;;
        --worktree-path)
            worktree_path="${2:-}"
            shift 2
            ;;
        --started-at)
            started_at="${2:-}"
            shift 2
            ;;
        --last-update)
            last_update="${2:-}"
            shift 2
            ;;
        --merge-target)
            merge_target="${2:-}"
            shift 2
            ;;
        --cleanup-status)
            cleanup_status="${2:-}"
            shift 2
            ;;
        --help|-h)
            usage
            exit 0
            ;;
        *)
            echo "worktree-lane-claim-helper: unknown argument: $1"
            usage
            exit 2
            ;;
    esac
done

cd "$ROOT_DIR"

if [[ ! -f "$LANE_STATE_FILE" ]]; then
    echo "worktree-lane-claim-helper: lane state file not found: $LANE_STATE_FILE"
    exit 2
fi

case "$ACTION" in
    claim)
        require_value "--lane-id" "$lane_id"
        require_value "--owner" "$owner"
        require_value "--prd" "$prd"
        require_value "--slice" "$slice"
        require_value "--owned-files" "$owned_files"

        if [[ -z "$branch" ]]; then
            branch="lane/$lane_id-$slice"
        fi

        reject_field_with_pipe "--lane-id" "$lane_id"
        reject_field_with_pipe "--branch" "$branch"
        reject_field_with_pipe "--worktree-path" "$worktree_path"
        reject_field_with_pipe "--owner" "$owner"
        reject_field_with_pipe "--prd" "$prd"
        reject_field_with_pipe "--slice" "$slice"
        reject_field_with_pipe "--owned-files" "$owned_files"
        reject_field_with_pipe "--started-at" "$started_at"
        reject_field_with_pipe "--last-update" "$last_update"
        reject_field_with_pipe "--merge-target" "$merge_target"
        reject_field_with_pipe "--cleanup-status" "$cleanup_status"

        set +e
        preflight_output="$(run_preflight 2>&1)"
        preflight_status=$?
        set -e

        active_lane_count_before="$(printf '%s\n' "$preflight_output" | field_value "declared_active_lane_count")"
        remaining_lane_capacity="$(printf '%s\n' "$preflight_output" | field_value "remaining_lane_capacity")"
        subagent_only_lane_claim_ready="$(printf '%s\n' "$preflight_output" | field_value "subagent_only_lane_claim_ready")"
        subagent_only_lane_claim_blocker="$(printf '%s\n' "$preflight_output" | field_value "subagent_only_lane_claim_blocker")"

        if [[ "$preflight_status" -ne 0 ]]; then
            echo "worktree-lane-claim-helper: preflight-output-begin"
            printf '%s\n' "$preflight_output"
            echo "worktree-lane-claim-helper: preflight-output-end"
            echo "worktree-lane-claim-helper: summary"
            echo "action=claim"
            echo "lane_state_file=$LANE_STATE_FILE"
            echo "lane_id=$lane_id"
            echo "active_lane_count_before=$active_lane_count_before"
            echo "active_lane_count_after=$active_lane_count_before"
            echo "remaining_lane_capacity=$remaining_lane_capacity"
            echo "claim_created=false"
            echo "claim_blocker=consistency_check_failed"
            echo "mutation_policy=lane_state_file_only_no_git_commits_branches_or_worktrees"
            exit 1
        fi

        if lane_id_exists "$lane_id"; then
            echo "worktree-lane-claim-helper: summary"
            echo "action=claim"
            echo "lane_state_file=$LANE_STATE_FILE"
            echo "lane_id=$lane_id"
            echo "active_lane_count_before=$active_lane_count_before"
            echo "active_lane_count_after=$active_lane_count_before"
            echo "remaining_lane_capacity=$remaining_lane_capacity"
            echo "claim_created=false"
            echo "claim_blocker=lane_id_exists"
            echo "mutation_policy=lane_state_file_only_no_git_commits_branches_or_worktrees"
            exit 1
        fi

        if [[ "$subagent_only_lane_claim_ready" != "true" ]]; then
            echo "worktree-lane-claim-helper: preflight-output-begin"
            printf '%s\n' "$preflight_output"
            echo "worktree-lane-claim-helper: preflight-output-end"
            echo "worktree-lane-claim-helper: summary"
            echo "action=claim"
            echo "lane_state_file=$LANE_STATE_FILE"
            echo "lane_id=$lane_id"
            echo "active_lane_count_before=$active_lane_count_before"
            echo "active_lane_count_after=$active_lane_count_before"
            echo "remaining_lane_capacity=$remaining_lane_capacity"
            echo "claim_created=false"
            echo "claim_blocker=$subagent_only_lane_claim_blocker"
            echo "mutation_policy=lane_state_file_only_no_git_commits_branches_or_worktrees"
            exit 1
        fi

        if [[ ! "$active_lane_count_before" =~ ^[0-9]+$ ]]; then
            echo "worktree-lane-claim-helper: active lane count is not numeric: $active_lane_count_before"
            exit 1
        fi

        active_lane_count_after=$((active_lane_count_before + 1))
        claimed_row="$lane_id | $branch | $worktree_path | $owner | $prd | $slice | $owned_files | claimed | $started_at | $last_update | $merge_target | $cleanup_status"

        rewrite_for_claim "$claimed_row" "$active_lane_count_after"
        post_consistency_output="$(run_consistency 2>&1)"
        post_declared_active_lane_count="$(printf '%s\n' "$post_consistency_output" | field_value "declared_active_lane_count")"
        post_table_active_lane_count="$(printf '%s\n' "$post_consistency_output" | field_value "table_active_lane_count")"

        echo "worktree-lane-claim-helper: post-consistency-output-begin"
        printf '%s\n' "$post_consistency_output"
        echo "worktree-lane-claim-helper: post-consistency-output-end"
        echo "worktree-lane-claim-helper: summary"
        echo "action=claim"
        echo "lane_state_file=$LANE_STATE_FILE"
        echo "lane_id=$lane_id"
        echo "branch=$branch"
        echo "worktree_path=$worktree_path"
        echo "owner=$owner"
        echo "prd=$prd"
        echo "slice=$slice"
        echo "owned_files=$owned_files"
        echo "status=claimed"
        echo "started_at=$started_at"
        echo "last_update=$last_update"
        echo "merge_target=$merge_target"
        echo "cleanup_status=$cleanup_status"
        echo "active_lane_count_before=$active_lane_count_before"
        echo "active_lane_count_after=$active_lane_count_after"
        echo "post_declared_active_lane_count=$post_declared_active_lane_count"
        echo "post_table_active_lane_count=$post_table_active_lane_count"
        echo "claim_created=true"
        echo "claim_blocker=none"
        echo "mutation_policy=lane_state_file_only_no_git_commits_branches_or_worktrees"
        echo "worktree-lane-claim-helper: PASS claim created"
        ;;
    release)
        require_value "--lane-id" "$lane_id"
        reject_field_with_pipe "--lane-id" "$lane_id"
        reject_field_with_pipe "--last-update" "$last_update"
        reject_field_with_pipe "--cleanup-status" "$cleanup_status"

        pre_release_output="$(run_consistency 2>&1)"
        active_lane_count_before="$(printf '%s\n' "$pre_release_output" | field_value "declared_active_lane_count")"
        if [[ ! "$active_lane_count_before" =~ ^[0-9]+$ ]]; then
            echo "worktree-lane-claim-helper: active lane count is not numeric: $active_lane_count_before"
            exit 1
        fi

        if ! active_lane_id_exists "$lane_id"; then
            echo "worktree-lane-claim-helper: summary"
            echo "action=release"
            echo "lane_state_file=$LANE_STATE_FILE"
            echo "lane_id=$lane_id"
            echo "active_lane_count_before=$active_lane_count_before"
            echo "active_lane_count_after=$active_lane_count_before"
            echo "release_archived=false"
            echo "release_blocker=lane_id_not_active"
            echo "mutation_policy=lane_state_file_only_no_git_commits_branches_or_worktrees"
            exit 1
        fi

        active_lane_count_after=$((active_lane_count_before - 1))
        rewrite_for_release "$lane_id" "$active_lane_count_after" "$last_update" "$cleanup_status"
        post_consistency_output="$(run_consistency 2>&1)"
        post_declared_active_lane_count="$(printf '%s\n' "$post_consistency_output" | field_value "declared_active_lane_count")"
        post_table_active_lane_count="$(printf '%s\n' "$post_consistency_output" | field_value "table_active_lane_count")"
        post_archived_lane_row_count="$(printf '%s\n' "$post_consistency_output" | field_value "archived_lane_row_count")"

        echo "worktree-lane-claim-helper: post-consistency-output-begin"
        printf '%s\n' "$post_consistency_output"
        echo "worktree-lane-claim-helper: post-consistency-output-end"
        echo "worktree-lane-claim-helper: summary"
        echo "action=release"
        echo "lane_state_file=$LANE_STATE_FILE"
        echo "lane_id=$lane_id"
        echo "active_lane_count_before=$active_lane_count_before"
        echo "active_lane_count_after=$active_lane_count_after"
        echo "post_declared_active_lane_count=$post_declared_active_lane_count"
        echo "post_table_active_lane_count=$post_table_active_lane_count"
        echo "post_archived_lane_row_count=$post_archived_lane_row_count"
        echo "release_archived=true"
        echo "release_blocker=none"
        echo "mutation_policy=lane_state_file_only_no_git_commits_branches_or_worktrees"
        echo "worktree-lane-claim-helper: PASS lane archived"
        ;;
    *)
        echo "worktree-lane-claim-helper: unknown action: $ACTION"
        usage
        exit 2
        ;;
esac
