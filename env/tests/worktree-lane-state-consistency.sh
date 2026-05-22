#!/usr/bin/env bash
# Read-only consistency check for the worktree/subagent lane ledger.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
FALLBACK_ROOT="$(dirname "$ENV_DIR")"
LANE_STATE_FILE="${FRASTRUCTURE_LANE_STATE_FILE:-dev-state/worktree-state.md}"
ACTIVE_STATUSES="claimed worktree_created subagent_running ready_to_merge merging cleanup_pending blocked"

normalize_path() {
    printf '%s' "$1" | sed 's#\\#/#g; s#/$##' | awk '{ print tolower($0) }'
}

one_line() {
    tr '\r\n' '  ' | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//'
}

cd "$FALLBACK_ROOT"
ROOT_DIR="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$ROOT_DIR"

set +e
head_verify_output="$(git rev-parse --verify HEAD 2>&1)"
head_verify_exit_status=$?
worktree_list_output="$(git worktree list --porcelain 2>&1)"
worktree_list_exit_status=$?
set -e

if [[ "$head_verify_exit_status" -eq 0 ]]; then
    head_status="ready"
else
    head_status="blocked_unborn_head"
fi

head_verify_output_line="$(printf '%s' "$head_verify_output" | one_line)"
git_worktree_count="$(printf '%s\n' "$worktree_list_output" | awk '/^worktree / { count++ } END { print count + 0 }')"
git_worktree_paths="$(printf '%s\n' "$worktree_list_output" | awk '/^worktree / { sub(/^worktree /, ""); print }')"
first_git_worktree_path="$(printf '%s\n' "$git_worktree_paths" | awk 'NF { print; exit }')"

git_worktree_main_only="false"
if [[ "$git_worktree_count" -eq 1 ]] && [[ -n "$first_git_worktree_path" ]]; then
    if [[ "$(normalize_path "$first_git_worktree_path")" == "$(normalize_path "$ROOT_DIR")" ]]; then
        git_worktree_main_only="true"
    fi
fi

lane_state_file_exists="false"
declared_active_lane_count="missing"
maximum_active_lanes="missing"
table_lane_row_count="0"
table_active_lane_count="0"
placeholder_row_count="0"
archived_lane_row_count="0"
invalid_lane_status_count="0"
active_worktree_path_count="0"
active_worktree_missing_count="0"
consistency_status="ok"
errors=()

record_error() {
    consistency_status="failed"
    errors+=("$1")
}

path_in_git_worktrees() {
    local needle
    local git_path
    needle="$(normalize_path "$1")"

    while IFS= read -r git_path; do
        [[ -n "$git_path" ]] || continue
        if [[ "$(normalize_path "$git_path")" == "$needle" ]]; then
            return 0
        fi
    done <<< "$git_worktree_paths"

    return 1
}

if [[ -f "$LANE_STATE_FILE" ]]; then
    lane_state_file_exists="true"

    declared_active_lane_count="$(awk -F': *' '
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
    ' "$LANE_STATE_FILE")"

    maximum_active_lanes="$(awk -F': *' '
        /^Maximum active lanes:/ {
            print $2
            found = 1
            exit
        }
        END {
            if (!found) {
                print "missing"
            }
        }
    ' "$LANE_STATE_FILE")"

    table_counts="$(awk -F'|' '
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
            lane_id = trim($1)
            status = trim($8)

            if (lane_id == "" || lane_id == "Lane ID" || lane_id ~ /^---$/) {
                next
            }

            rows++

            if (lane_id == "_none_") {
                placeholder++
                next
            }

            if (is_active_status(status)) {
                active++
            } else if (status == "archived") {
                archived++
            } else {
                invalid++
            }
        }
        END {
            print "table_lane_row_count=" rows + 0
            print "table_active_lane_count=" active + 0
            print "placeholder_row_count=" placeholder + 0
            print "archived_lane_row_count=" archived + 0
            print "invalid_lane_status_count=" invalid + 0
        }
    ' "$LANE_STATE_FILE")"

    eval "$table_counts"

    active_worktree_paths="$(awk -F'|' '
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
            lane_id = trim($1)
            worktree_path = trim($3)
            status = trim($8)

            if (lane_id == "" || lane_id == "Lane ID" || lane_id ~ /^---$/ || lane_id == "_none_") {
                next
            }

            if (is_active_status(status) && worktree_path != "" && worktree_path != "_none_") {
                print worktree_path
            }
        }
    ' "$LANE_STATE_FILE")"

    while IFS= read -r active_worktree_path; do
        [[ -n "$active_worktree_path" ]] || continue
        active_worktree_path_count=$((active_worktree_path_count + 1))
        if ! path_in_git_worktrees "$active_worktree_path"; then
            active_worktree_missing_count=$((active_worktree_missing_count + 1))
        fi
    done <<< "$active_worktree_paths"
else
    record_error "lane_state_file_missing"
fi

if [[ "$worktree_list_exit_status" -ne 0 ]]; then
    record_error "git_worktree_list_failed"
fi

if [[ "$lane_state_file_exists" == "true" ]]; then
    if [[ ! "$declared_active_lane_count" =~ ^[0-9]+$ ]]; then
        record_error "declared_active_lane_count_missing_or_not_integer"
    elif [[ "$declared_active_lane_count" -ne "$table_active_lane_count" ]]; then
        record_error "active_lane_count_mismatch"
    fi

    if [[ "$invalid_lane_status_count" -ne 0 ]]; then
        record_error "invalid_lane_status"
    fi

    if [[ ! "$maximum_active_lanes" =~ ^[0-9]+$ ]]; then
        record_error "maximum_active_lanes_missing_or_not_integer"
    elif [[ "$table_active_lane_count" -gt "$maximum_active_lanes" ]]; then
        record_error "active_lane_count_exceeds_capacity"
    fi

    if [[ "$table_active_lane_count" -eq 0 ]] && [[ "$git_worktree_count" -ne 1 ]]; then
        record_error "zero_active_lanes_with_extra_git_worktrees"
    fi

    if [[ "$active_worktree_missing_count" -ne 0 ]]; then
        record_error "active_lane_worktree_path_missing_from_git"
    fi
fi

if [[ "$head_status" == "blocked_unborn_head" ]] && [[ "$git_worktree_main_only" != "true" ]]; then
    record_error "unborn_head_without_single_main_worktree"
fi

echo "worktree-lane-state-consistency: summary"
echo "repo_root=$ROOT_DIR"
echo "lane_state_file=$LANE_STATE_FILE"
echo "lane_state_file_exists=$lane_state_file_exists"
echo "declared_active_lane_count=$declared_active_lane_count"
echo "maximum_active_lanes=$maximum_active_lanes"
echo "table_lane_row_count=$table_lane_row_count"
echo "table_active_lane_count=$table_active_lane_count"
echo "placeholder_row_count=$placeholder_row_count"
echo "archived_lane_row_count=$archived_lane_row_count"
echo "invalid_lane_status_count=$invalid_lane_status_count"
echo "active_statuses=$ACTIVE_STATUSES"
echo "head_status=$head_status"
echo "head_verify_exit_status=$head_verify_exit_status"
echo "head_verify_output=$head_verify_output_line"
echo "git_worktree_list_exit_status=$worktree_list_exit_status"
echo "git_worktree_count=$git_worktree_count"
echo "git_worktree_main_only=$git_worktree_main_only"
echo "active_worktree_path_count=$active_worktree_path_count"
echo "active_worktree_missing_count=$active_worktree_missing_count"
echo "consistency_status=$consistency_status"
echo "mutation_policy=read_only_no_commits_branches_or_worktrees"
echo "worktree-lane-state-consistency: worktree-list-begin"
printf '%s\n' "$worktree_list_output"
echo "worktree-lane-state-consistency: worktree-list-end"

if [[ "${#errors[@]}" -gt 0 ]]; then
    for error in "${errors[@]}"; do
        echo "worktree-lane-state-consistency: error=$error"
    done
    exit 1
fi

echo "worktree-lane-state-consistency: PASS ledger matches active rows and Git worktree state"
