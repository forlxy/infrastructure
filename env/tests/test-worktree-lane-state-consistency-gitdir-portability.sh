#!/usr/bin/env bash
# Focused live-lane proof for WSL Bash reading a Git-for-Windows worktree .git file.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
HELPER_SCRIPT="$SCRIPT_DIR/worktree-lane-state-consistency.sh"
GIT_FILE="$ROOT_DIR/.git"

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

windows_style_path() {
    local value="$1"
    local drive
    local rest

    if [[ "$value" =~ ^/mnt/([A-Za-z])/(.*)$ ]]; then
        drive="$(printf '%s' "${BASH_REMATCH[1]}" | awk '{ print toupper($0) }')"
        rest="${BASH_REMATCH[2]}"
        printf '%s:/%s' "$drive" "$rest"
    else
        printf '%s' "$value"
    fi
}

require_line() {
    local output="$1"
    local pattern="$2"
    local name="$3"

    if grep -qE "$pattern" <<< "$output"; then
        echo "test-worktree-lane-state-consistency-gitdir-portability: PASS $name"
    else
        echo "test-worktree-lane-state-consistency-gitdir-portability: missing $name"
        echo "test-worktree-lane-state-consistency-gitdir-portability: helper-output-begin"
        printf '%s\n' "$output"
        echo "test-worktree-lane-state-consistency-gitdir-portability: helper-output-end"
        exit 1
    fi
}

require_fixed_line() {
    local output="$1"
    local expected="$2"
    local name="$3"

    if grep -qxF "$expected" <<< "$output"; then
        echo "test-worktree-lane-state-consistency-gitdir-portability: PASS $name"
    else
        echo "test-worktree-lane-state-consistency-gitdir-portability: missing $name"
        echo "test-worktree-lane-state-consistency-gitdir-portability: helper-output-begin"
        printf '%s\n' "$output"
        echo "test-worktree-lane-state-consistency-gitdir-portability: helper-output-end"
        exit 1
    fi
}

if [[ ! -f "$GIT_FILE" ]]; then
    echo "test-worktree-lane-state-consistency-gitdir-portability: missing .git file at $GIT_FILE"
    exit 1
fi

raw_gitdir="$(sed -n 's/^gitdir:[[:space:]]*//p' "$GIT_FILE" | tr -d '\r' | head -n 1)"
if [[ ! "$raw_gitdir" =~ ^[A-Za-z]:[\\/] ]]; then
    echo "test-worktree-lane-state-consistency-gitdir-portability: .git does not contain a Windows gitdir path"
    echo "test-worktree-lane-state-consistency-gitdir-portability: raw_gitdir=$raw_gitdir"
    exit 1
fi

set +e
helper_output="$(bash "$HELPER_SCRIPT" 2>&1)"
helper_exit_status=$?
set -e

git_context_source="$(printf '%s\n' "$helper_output" | field_value "git_context_source")"
declared_active_lane_count="$(printf '%s\n' "$helper_output" | field_value "declared_active_lane_count")"
table_active_lane_count="$(printf '%s\n' "$helper_output" | field_value "table_active_lane_count")"
git_worktree_count="$(printf '%s\n' "$helper_output" | field_value "git_worktree_count")"
active_worktree_path_count="$(printf '%s\n' "$helper_output" | field_value "active_worktree_path_count")"
active_worktree_missing_count="$(printf '%s\n' "$helper_output" | field_value "active_worktree_missing_count")"
consistency_status="$(printf '%s\n' "$helper_output" | field_value "consistency_status")"
expected_worktree_path="$(windows_style_path "$ROOT_DIR")"

echo "worktree_lane_state_gitdir_portability_windows_gitdir=true"
echo "worktree_lane_state_gitdir_portability_helper_exit_status=$helper_exit_status"
echo "worktree_lane_state_gitdir_portability_git_context_source=$git_context_source"
echo "worktree_lane_state_gitdir_portability_declared_active_lane_count=$declared_active_lane_count"
echo "worktree_lane_state_gitdir_portability_table_active_lane_count=$table_active_lane_count"
echo "worktree_lane_state_gitdir_portability_git_worktree_count=$git_worktree_count"
echo "worktree_lane_state_gitdir_portability_active_worktree_path_count=$active_worktree_path_count"
echo "worktree_lane_state_gitdir_portability_active_worktree_missing_count=$active_worktree_missing_count"
echo "worktree_lane_state_gitdir_portability_consistency_status=$consistency_status"

if [[ "$helper_exit_status" -ne 0 ]]; then
    echo "test-worktree-lane-state-consistency-gitdir-portability: helper failed"
    echo "test-worktree-lane-state-consistency-gitdir-portability: helper-output-begin"
    printf '%s\n' "$helper_output"
    echo "test-worktree-lane-state-consistency-gitdir-portability: helper-output-end"
    exit 1
fi

require_line "$helper_output" '^git_context_source=explicit_gitdir$' "explicit Git-dir fallback"
require_line "$helper_output" '^declared_active_lane_count=1$' "declared active lane count"
require_line "$helper_output" '^table_active_lane_count=1$' "table active lane count"
require_line "$helper_output" '^git_worktree_count=2$' "Git worktree count"
require_line "$helper_output" '^active_worktree_path_count=1$' "active worktree path count"
require_line "$helper_output" '^active_worktree_missing_count=0$' "active worktree path present"
require_line "$helper_output" '^consistency_status=ok$' "consistency status"
require_fixed_line "$helper_output" "worktree ${expected_worktree_path}" "expected auxiliary worktree path"
require_line "$helper_output" '^worktree-lane-state-consistency: PASS ledger matches active rows and Git worktree state$' "helper PASS line"

echo "test-worktree-lane-state-consistency-gitdir-portability: PASS live auxiliary worktree gitdir portability verified"
