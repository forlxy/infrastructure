#!/usr/bin/env bash
# Negative proof for the worktree lane claim preflight helper.
#
# The preflight helper must report capacity_full when a temporary lane ledger
# already has two active lanes. The real ledger must remain unchanged.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
PREFLIGHT_HELPER="$SCRIPT_DIR/worktree-lane-claim-preflight.sh"
CONSISTENCY_HELPER="$SCRIPT_DIR/worktree-lane-state-consistency.sh"
REAL_LANE_STATE_FILE="$ROOT_DIR/dev-state/worktree-state.md"

TMP_DIR="$(mktemp -d)"
BACKUP="$TMP_DIR/worktree-state.md.original"
BROKEN_LANE_STATE_FILE="$TMP_DIR/worktree-state.md.broken"
cp "$REAL_LANE_STATE_FILE" "$BACKUP"
cp "$BACKUP" "$BROKEN_LANE_STATE_FILE"

restore_lane_state() {
    if ! cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"; then
        cp "$BACKUP" "$REAL_LANE_STATE_FILE"
    fi
}

cleanup() {
    restore_lane_state
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

SOURCE_COUNT_LINE='Active lane count: 0'
BROKEN_COUNT_LINE='Active lane count: 2'
SOURCE_PLACEHOLDER_ROW='_none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_'
BROKEN_LANE_ROWS='lane-claim-preflight-negative-1 | _none_ | _none_ | temp-proof | dev-state/prd-worktree-lane-claim-preflight-negative-proof.md | worktree-lane-claim-preflight-negative-proof | temp-ledger-only | claimed | 2026-05-22 | 2026-05-22 | master | not_created
lane-claim-preflight-negative-2 | _none_ | _none_ | temp-proof | dev-state/prd-worktree-lane-claim-preflight-negative-proof.md | worktree-lane-claim-preflight-negative-proof | temp-ledger-only | claimed | 2026-05-22 | 2026-05-22 | master | not_created'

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

table_active_lane_count() {
    awk -F'|' '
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

            if (lane_id == "" || lane_id == "Lane ID" || lane_id ~ /^---$/ || lane_id == "_none_") {
                next
            }

            if (is_active_status(status)) {
                active++
            }
        }
        END {
            print active + 0
        }
    ' "$1"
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

source_declared_active_lane_count="$(declared_active_lane_count "$REAL_LANE_STATE_FILE")"
source_table_active_lane_count="$(table_active_lane_count "$REAL_LANE_STATE_FILE")"

if [[ "$source_declared_active_lane_count" != "0" ]]; then
    echo "test-worktree-lane-claim-preflight-negative-proof: expected source Active lane count to be 0"
    exit 1
fi

if [[ "$source_table_active_lane_count" != "0" ]]; then
    echo "test-worktree-lane-claim-preflight-negative-proof: expected source table active lane count to be 0"
    exit 1
fi

awk -v source_count="$SOURCE_COUNT_LINE" \
    -v broken_count="$BROKEN_COUNT_LINE" \
    -v placeholder="$SOURCE_PLACEHOLDER_ROW" \
    -v rows="$BROKEN_LANE_ROWS" '
    $0 == source_count && !count_changed {
        print broken_count
        count_changed = 1
        next
    }
    $0 == placeholder && !table_changed {
        print rows
        table_changed = 1
        next
    }
    {
        print
    }
    END {
        if (!count_changed || !table_changed) {
            exit 1
        }
    }
' "$BACKUP" > "$TMP_DIR/worktree-state.md.mutated"
cp "$TMP_DIR/worktree-state.md.mutated" "$BROKEN_LANE_STATE_FILE"

if cmp -s "$BACKUP" "$BROKEN_LANE_STATE_FILE"; then
    echo "test-worktree-lane-claim-preflight-negative-proof: mutation did not change temporary worktree-state.md copy"
    exit 1
fi

if ! cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"; then
    echo "test-worktree-lane-claim-preflight-negative-proof: real worktree-state.md changed during temporary mutation setup"
    exit 1
fi

broken_declared_active_lane_count="$(declared_active_lane_count "$BROKEN_LANE_STATE_FILE")"
broken_table_active_lane_count="$(table_active_lane_count "$BROKEN_LANE_STATE_FILE")"

if [[ "$broken_declared_active_lane_count" != "2" ]]; then
    echo "test-worktree-lane-claim-preflight-negative-proof: mutation did not set Active lane count to 2"
    exit 1
fi

if [[ "$broken_table_active_lane_count" != "2" ]]; then
    echo "test-worktree-lane-claim-preflight-negative-proof: mutation did not create two active lane rows"
    exit 1
fi

bash "$CONSISTENCY_HELPER" >/dev/null

set +e
negative_output="$(FRASTRUCTURE_LANE_STATE_FILE="$BROKEN_LANE_STATE_FILE" bash "$PREFLIGHT_HELPER" 2>&1)"
negative_status=$?
set -e

remaining_lane_capacity="$(printf '%s\n' "$negative_output" | field_value "remaining_lane_capacity")"
subagent_only_lane_claim_ready="$(printf '%s\n' "$negative_output" | field_value "subagent_only_lane_claim_ready")"
subagent_only_lane_claim_blocker="$(printf '%s\n' "$negative_output" | field_value "subagent_only_lane_claim_blocker")"
git_worktree_lane_claim_ready="$(printf '%s\n' "$negative_output" | field_value "git_worktree_lane_claim_ready")"
git_worktree_lane_claim_blocker="$(printf '%s\n' "$negative_output" | field_value "git_worktree_lane_claim_blocker")"
lane_state_claim_created="$(printf '%s\n' "$negative_output" | field_value "lane_state_claim_created")"

if [[ "$negative_status" -eq 0 ]] &&
    [[ "$remaining_lane_capacity" == "0" ]] &&
    [[ "$subagent_only_lane_claim_ready" == "false" ]] &&
    [[ "$subagent_only_lane_claim_blocker" == "capacity_full" ]] &&
    [[ "$git_worktree_lane_claim_ready" == "false" ]] &&
    [[ "$git_worktree_lane_claim_blocker" == "capacity_full" ]] &&
    [[ "$lane_state_claim_created" == "false" ]]; then
    expected_capacity_full_match="true"
else
    expected_capacity_full_match="false"
fi

echo "test-worktree-lane-claim-preflight-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "test-worktree-lane-claim-preflight-negative-proof: validator-output-end"
echo "worktree_lane_claim_preflight_negative_source_declared_active_lane_count=$source_declared_active_lane_count"
echo "worktree_lane_claim_preflight_negative_source_table_active_lane_count=$source_table_active_lane_count"
echo "worktree_lane_claim_preflight_negative_broken_declared_active_lane_count=$broken_declared_active_lane_count"
echo "worktree_lane_claim_preflight_negative_broken_table_active_lane_count=$broken_table_active_lane_count"
echo "worktree_lane_claim_preflight_negative_broken_file=$BROKEN_LANE_STATE_FILE"
echo "worktree_lane_claim_preflight_negative_exit_status=$negative_status"
echo "worktree_lane_claim_preflight_negative_remaining_lane_capacity=$remaining_lane_capacity"
echo "worktree_lane_claim_preflight_negative_subagent_only_lane_claim_ready=$subagent_only_lane_claim_ready"
echo "worktree_lane_claim_preflight_negative_subagent_only_lane_claim_blocker=$subagent_only_lane_claim_blocker"
echo "worktree_lane_claim_preflight_negative_git_worktree_lane_claim_ready=$git_worktree_lane_claim_ready"
echo "worktree_lane_claim_preflight_negative_git_worktree_lane_claim_blocker=$git_worktree_lane_claim_blocker"
echo "worktree_lane_claim_preflight_negative_lane_state_claim_created=$lane_state_claim_created"
echo "worktree_lane_claim_preflight_negative_expected_capacity_full_match=$expected_capacity_full_match"

restore_lane_state

if cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"; then
    worktree_lane_claim_preflight_negative_restored_match="true"
else
    worktree_lane_claim_preflight_negative_restored_match="false"
fi

echo "worktree_lane_claim_preflight_negative_restored_match=$worktree_lane_claim_preflight_negative_restored_match"

if [[ "$negative_status" -ne 0 ]]; then
    echo "test-worktree-lane-claim-preflight-negative-proof: expected preflight helper to report capacity without failing"
    exit 1
fi

if [[ "$expected_capacity_full_match" != "true" ]]; then
    echo "test-worktree-lane-claim-preflight-negative-proof: expected capacity_full readiness fields were not found"
    exit 1
fi

if [[ "$worktree_lane_claim_preflight_negative_restored_match" != "true" ]]; then
    echo "test-worktree-lane-claim-preflight-negative-proof: dev-state/worktree-state.md was not restored"
    exit 1
fi

bash "$PREFLIGHT_HELPER" >/dev/null
bash "$TEST_SCRIPT" >/dev/null

echo "worktree_lane_claim_preflight_negative_post_restore_validation=pass"
echo "test-worktree-lane-claim-preflight-negative-proof: PASS capacity-full blocker captured; dev-state/worktree-state.md restored"
