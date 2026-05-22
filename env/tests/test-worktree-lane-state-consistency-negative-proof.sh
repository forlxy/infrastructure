#!/usr/bin/env bash
# Negative proof for the worktree lane state consistency helper.
#
# The consistency helper must fail when the lane ledger declares an active
# lane count that does not match the active rows in the lane table.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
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
BROKEN_COUNT_LINE='Active lane count: 1'
EXPECTED_ERROR='worktree-lane-state-consistency: error=active_lane_count_mismatch'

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

source_declared_active_lane_count="$(declared_active_lane_count "$REAL_LANE_STATE_FILE")"

if [[ "$source_declared_active_lane_count" != "0" ]]; then
    echo "test-worktree-lane-state-consistency-negative-proof: expected source Active lane count to be 0"
    exit 1
fi

awk -v source="$SOURCE_COUNT_LINE" -v broken="$BROKEN_COUNT_LINE" '
    $0 == source && !changed {
        print broken
        changed = 1
        next
    }
    {
        print
    }
    END {
        if (!changed) {
            exit 1
        }
    }
' "$BACKUP" > "$TMP_DIR/worktree-state.md.mutated"
cp "$TMP_DIR/worktree-state.md.mutated" "$BROKEN_LANE_STATE_FILE"

if cmp -s "$BACKUP" "$BROKEN_LANE_STATE_FILE"; then
    echo "test-worktree-lane-state-consistency-negative-proof: mutation did not change temporary worktree-state.md copy"
    exit 1
fi

if ! cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"; then
    echo "test-worktree-lane-state-consistency-negative-proof: real worktree-state.md changed during temporary mutation setup"
    exit 1
fi

broken_declared_active_lane_count="$(declared_active_lane_count "$BROKEN_LANE_STATE_FILE")"

if [[ "$broken_declared_active_lane_count" != "1" ]]; then
    echo "test-worktree-lane-state-consistency-negative-proof: mutation did not set Active lane count to 1"
    exit 1
fi

set +e
negative_output="$(FRASTRUCTURE_LANE_STATE_FILE="$BROKEN_LANE_STATE_FILE" bash "$CONSISTENCY_HELPER" 2>&1)"
negative_status=$?
set -e

if awk -v expected="$EXPECTED_ERROR" '
    index($0, expected) { found = 1 }
    END { exit found ? 0 : 1 }
' <<< "$negative_output"; then
    expected_failure_match="true"
else
    expected_failure_match="false"
fi

echo "test-worktree-lane-state-consistency-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "test-worktree-lane-state-consistency-negative-proof: validator-output-end"
echo "worktree_lane_state_consistency_negative_source_declared_active_lane_count=$source_declared_active_lane_count"
echo "worktree_lane_state_consistency_negative_broken_declared_active_lane_count=$broken_declared_active_lane_count"
echo "worktree_lane_state_consistency_negative_broken_file=$BROKEN_LANE_STATE_FILE"
echo "worktree_lane_state_consistency_negative_exit_status=$negative_status"
echo "worktree_lane_state_consistency_negative_expected_failure_match=$expected_failure_match"

restore_lane_state

if cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"; then
    worktree_lane_state_consistency_negative_restored_match="true"
else
    worktree_lane_state_consistency_negative_restored_match="false"
fi

echo "worktree_lane_state_consistency_negative_restored_match=$worktree_lane_state_consistency_negative_restored_match"

if [[ "$negative_status" -eq 0 ]]; then
    echo "test-worktree-lane-state-consistency-negative-proof: expected consistency helper to fail"
    exit 1
fi

if [[ "$expected_failure_match" != "true" ]]; then
    echo "test-worktree-lane-state-consistency-negative-proof: expected consistency mismatch failure was not found"
    exit 1
fi

if [[ "$worktree_lane_state_consistency_negative_restored_match" != "true" ]]; then
    echo "test-worktree-lane-state-consistency-negative-proof: dev-state/worktree-state.md was not restored"
    exit 1
fi

bash "$CONSISTENCY_HELPER" >/dev/null
bash "$TEST_SCRIPT" >/dev/null

echo "worktree_lane_state_consistency_negative_post_restore_validation=pass"
echo "test-worktree-lane-state-consistency-negative-proof: PASS expected failure captured; dev-state/worktree-state.md restored"
