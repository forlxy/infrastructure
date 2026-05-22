#!/usr/bin/env bash
# Focused proof for temp-ledger lane claim/release transactions.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
CLAIM_HELPER="$SCRIPT_DIR/worktree-lane-claim-helper.sh"
CONSISTENCY_HELPER="$SCRIPT_DIR/worktree-lane-state-consistency.sh"
REAL_LANE_STATE_FILE="$ROOT_DIR/dev-state/worktree-state.md"

TMP_DIR="$(mktemp -d)"
BACKUP="$TMP_DIR/worktree-state.md.original"
CLAIM_LANE_STATE_FILE="$TMP_DIR/worktree-state.md.claim"
FULL_LANE_STATE_FILE="$TMP_DIR/worktree-state.md.full"
FULL_LANE_STATE_BEFORE="$TMP_DIR/worktree-state.md.full.before"

cp "$REAL_LANE_STATE_FILE" "$BACKUP"
cp "$BACKUP" "$CLAIM_LANE_STATE_FILE"
cp "$BACKUP" "$FULL_LANE_STATE_FILE"

restore_real_lane_state() {
    if ! cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"; then
        cp "$BACKUP" "$REAL_LANE_STATE_FILE"
    fi
}

cleanup() {
    restore_real_lane_state
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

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

archived_lane_row_count() {
    awk -F'|' '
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
            lane_id = trim($1)
            status = trim($8)

            if (lane_id == "" || lane_id == "Lane ID" || lane_id ~ /^---$/ || lane_id == "_none_") {
                next
            }

            if (status == "archived") {
                archived++
            }
        }
        END {
            print archived + 0
        }
    ' "$1"
}

source_declared_active_lane_count="$(declared_active_lane_count "$REAL_LANE_STATE_FILE")"
source_table_active_lane_count="$(table_active_lane_count "$REAL_LANE_STATE_FILE")"

if [[ "$source_declared_active_lane_count" != "0" ]]; then
    echo "test-worktree-lane-claim-helper: expected source Active lane count to be 0"
    exit 1
fi

if [[ "$source_table_active_lane_count" != "0" ]]; then
    echo "test-worktree-lane-claim-helper: expected source table active lane count to be 0"
    exit 1
fi

claim_output="$(
    FRASTRUCTURE_LANE_STATE_FILE="$CLAIM_LANE_STATE_FILE" bash "$CLAIM_HELPER" claim \
        --lane-id lane-claim-helper-proof \
        --owner temp-proof \
        --prd dev-state/prd-worktree-lane-claim-helper.md \
        --slice worktree-lane-claim-helper \
        --owned-files temp-ledger-only \
        --branch lane/lane-claim-helper-proof-worktree-lane-claim-helper \
        --worktree-path _none_ \
        --started-at 2026-05-22 \
        --last-update 2026-05-22 \
        --merge-target master \
        --cleanup-status not_created 2>&1
)"

claim_created="$(printf '%s\n' "$claim_output" | field_value "claim_created")"
claim_blocker="$(printf '%s\n' "$claim_output" | field_value "claim_blocker")"
claim_active_lane_count_before="$(printf '%s\n' "$claim_output" | field_value "active_lane_count_before")"
claim_active_lane_count_after="$(printf '%s\n' "$claim_output" | field_value "active_lane_count_after")"
claim_post_declared_active_lane_count="$(printf '%s\n' "$claim_output" | field_value "post_declared_active_lane_count")"
claim_post_table_active_lane_count="$(printf '%s\n' "$claim_output" | field_value "post_table_active_lane_count")"

if [[ "$claim_created" != "true" ]] ||
    [[ "$claim_blocker" != "none" ]] ||
    [[ "$claim_active_lane_count_before" != "0" ]] ||
    [[ "$claim_active_lane_count_after" != "1" ]] ||
    [[ "$claim_post_declared_active_lane_count" != "1" ]] ||
    [[ "$claim_post_table_active_lane_count" != "1" ]]; then
    echo "test-worktree-lane-claim-helper: claim output did not match expected transaction fields"
    printf '%s\n' "$claim_output"
    exit 1
fi

CLAIMED_ROW='lane-claim-helper-proof | lane/lane-claim-helper-proof-worktree-lane-claim-helper | _none_ | temp-proof | dev-state/prd-worktree-lane-claim-helper.md | worktree-lane-claim-helper | temp-ledger-only | claimed | 2026-05-22 | 2026-05-22 | master | not_created'
if ! grep -Fqx "$CLAIMED_ROW" "$CLAIM_LANE_STATE_FILE"; then
    echo "test-worktree-lane-claim-helper: claimed row was not written with all required fields"
    exit 1
fi

FRASTRUCTURE_LANE_STATE_FILE="$CLAIM_LANE_STATE_FILE" bash "$CONSISTENCY_HELPER" >/dev/null

release_output="$(
    FRASTRUCTURE_LANE_STATE_FILE="$CLAIM_LANE_STATE_FILE" bash "$CLAIM_HELPER" release \
        --lane-id lane-claim-helper-proof \
        --last-update 2026-05-22 \
        --cleanup-status archived_by_helper 2>&1
)"

release_archived="$(printf '%s\n' "$release_output" | field_value "release_archived")"
release_blocker="$(printf '%s\n' "$release_output" | field_value "release_blocker")"
release_active_lane_count_before="$(printf '%s\n' "$release_output" | field_value "active_lane_count_before")"
release_active_lane_count_after="$(printf '%s\n' "$release_output" | field_value "active_lane_count_after")"
release_post_declared_active_lane_count="$(printf '%s\n' "$release_output" | field_value "post_declared_active_lane_count")"
release_post_table_active_lane_count="$(printf '%s\n' "$release_output" | field_value "post_table_active_lane_count")"
release_post_archived_lane_row_count="$(printf '%s\n' "$release_output" | field_value "post_archived_lane_row_count")"

if [[ "$release_archived" != "true" ]] ||
    [[ "$release_blocker" != "none" ]] ||
    [[ "$release_active_lane_count_before" != "1" ]] ||
    [[ "$release_active_lane_count_after" != "0" ]] ||
    [[ "$release_post_declared_active_lane_count" != "0" ]] ||
    [[ "$release_post_table_active_lane_count" != "0" ]] ||
    [[ "$release_post_archived_lane_row_count" != "1" ]]; then
    echo "test-worktree-lane-claim-helper: release output did not match expected transaction fields"
    printf '%s\n' "$release_output"
    exit 1
fi

ARCHIVED_ROW='lane-claim-helper-proof | lane/lane-claim-helper-proof-worktree-lane-claim-helper | _none_ | temp-proof | dev-state/prd-worktree-lane-claim-helper.md | worktree-lane-claim-helper | temp-ledger-only | archived | 2026-05-22 | 2026-05-22 | master | archived_by_helper'
if ! grep -Fqx "$ARCHIVED_ROW" "$CLAIM_LANE_STATE_FILE"; then
    echo "test-worktree-lane-claim-helper: release did not archive the lane row"
    exit 1
fi

FRASTRUCTURE_LANE_STATE_FILE="$CLAIM_LANE_STATE_FILE" bash "$CONSISTENCY_HELPER" >/dev/null

SOURCE_COUNT_LINE='Active lane count: 0'
FULL_COUNT_LINE='Active lane count: 2'
SOURCE_PLACEHOLDER_ROW='_none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_'
FULL_LANE_ROWS='lane-claim-helper-full-1 | _none_ | _none_ | temp-proof | dev-state/prd-worktree-lane-claim-helper.md | worktree-lane-claim-helper | temp-ledger-only | claimed | 2026-05-22 | 2026-05-22 | master | not_created
lane-claim-helper-full-2 | _none_ | _none_ | temp-proof | dev-state/prd-worktree-lane-claim-helper.md | worktree-lane-claim-helper | temp-ledger-only | claimed | 2026-05-22 | 2026-05-22 | master | not_created'

awk -v source_count="$SOURCE_COUNT_LINE" \
    -v full_count="$FULL_COUNT_LINE" \
    -v placeholder="$SOURCE_PLACEHOLDER_ROW" \
    -v rows="$FULL_LANE_ROWS" '
    $0 == source_count && !count_changed {
        print full_count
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
' "$BACKUP" > "$TMP_DIR/worktree-state.md.full.mutated"
cp "$TMP_DIR/worktree-state.md.full.mutated" "$FULL_LANE_STATE_FILE"
cp "$FULL_LANE_STATE_FILE" "$FULL_LANE_STATE_BEFORE"

FRASTRUCTURE_LANE_STATE_FILE="$FULL_LANE_STATE_FILE" bash "$CONSISTENCY_HELPER" >/dev/null

set +e
capacity_output="$(
    FRASTRUCTURE_LANE_STATE_FILE="$FULL_LANE_STATE_FILE" bash "$CLAIM_HELPER" claim \
        --lane-id lane-claim-helper-over-capacity \
        --owner temp-proof \
        --prd dev-state/prd-worktree-lane-claim-helper.md \
        --slice worktree-lane-claim-helper \
        --owned-files temp-ledger-only \
        --branch lane/lane-claim-helper-over-capacity \
        --worktree-path _none_ \
        --started-at 2026-05-22 \
        --last-update 2026-05-22 \
        --merge-target master \
        --cleanup-status not_created 2>&1
)"
capacity_status=$?
set -e

capacity_claim_created="$(printf '%s\n' "$capacity_output" | field_value "claim_created")"
capacity_claim_blocker="$(printf '%s\n' "$capacity_output" | field_value "claim_blocker")"
capacity_active_lane_count_before="$(printf '%s\n' "$capacity_output" | field_value "active_lane_count_before")"
capacity_active_lane_count_after="$(printf '%s\n' "$capacity_output" | field_value "active_lane_count_after")"

if [[ "$capacity_status" -eq 0 ]] ||
    [[ "$capacity_claim_created" != "false" ]] ||
    [[ "$capacity_claim_blocker" != "capacity_full" ]] ||
    [[ "$capacity_active_lane_count_before" != "2" ]] ||
    [[ "$capacity_active_lane_count_after" != "2" ]]; then
    echo "test-worktree-lane-claim-helper: full-capacity refusal output did not match expected fields"
    printf '%s\n' "$capacity_output"
    exit 1
fi

if cmp -s "$FULL_LANE_STATE_BEFORE" "$FULL_LANE_STATE_FILE"; then
    capacity_full_temp_ledger_unchanged="true"
else
    capacity_full_temp_ledger_unchanged="false"
fi

if [[ "$capacity_full_temp_ledger_unchanged" != "true" ]]; then
    echo "test-worktree-lane-claim-helper: capacity-full refusal changed the temp ledger"
    exit 1
fi

if cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"; then
    real_lane_state_unchanged="true"
else
    real_lane_state_unchanged="false"
fi

echo "test-worktree-lane-claim-helper: claim-output-begin"
printf '%s\n' "$claim_output"
echo "test-worktree-lane-claim-helper: claim-output-end"
echo "test-worktree-lane-claim-helper: release-output-begin"
printf '%s\n' "$release_output"
echo "test-worktree-lane-claim-helper: release-output-end"
echo "test-worktree-lane-claim-helper: capacity-output-begin"
printf '%s\n' "$capacity_output"
echo "test-worktree-lane-claim-helper: capacity-output-end"
echo "worktree_lane_claim_helper_source_declared_active_lane_count=$source_declared_active_lane_count"
echo "worktree_lane_claim_helper_source_table_active_lane_count=$source_table_active_lane_count"
echo "worktree_lane_claim_helper_claim_created=$claim_created"
echo "worktree_lane_claim_helper_claim_blocker=$claim_blocker"
echo "worktree_lane_claim_helper_claim_active_lane_count_before=$claim_active_lane_count_before"
echo "worktree_lane_claim_helper_claim_active_lane_count_after=$claim_active_lane_count_after"
echo "worktree_lane_claim_helper_claim_post_declared_active_lane_count=$claim_post_declared_active_lane_count"
echo "worktree_lane_claim_helper_claim_post_table_active_lane_count=$claim_post_table_active_lane_count"
echo "worktree_lane_claim_helper_release_archived=$release_archived"
echo "worktree_lane_claim_helper_release_blocker=$release_blocker"
echo "worktree_lane_claim_helper_release_active_lane_count_before=$release_active_lane_count_before"
echo "worktree_lane_claim_helper_release_active_lane_count_after=$release_active_lane_count_after"
echo "worktree_lane_claim_helper_release_post_declared_active_lane_count=$release_post_declared_active_lane_count"
echo "worktree_lane_claim_helper_release_post_table_active_lane_count=$release_post_table_active_lane_count"
echo "worktree_lane_claim_helper_release_post_archived_lane_row_count=$release_post_archived_lane_row_count"
echo "worktree_lane_claim_helper_capacity_exit_status=$capacity_status"
echo "worktree_lane_claim_helper_capacity_claim_created=$capacity_claim_created"
echo "worktree_lane_claim_helper_capacity_claim_blocker=$capacity_claim_blocker"
echo "worktree_lane_claim_helper_capacity_active_lane_count_before=$capacity_active_lane_count_before"
echo "worktree_lane_claim_helper_capacity_active_lane_count_after=$capacity_active_lane_count_after"
echo "worktree_lane_claim_helper_capacity_full_temp_ledger_unchanged=$capacity_full_temp_ledger_unchanged"
echo "worktree_lane_claim_helper_real_lane_state_unchanged=$real_lane_state_unchanged"
echo "worktree_lane_claim_helper_claim_temp_file=$CLAIM_LANE_STATE_FILE"
echo "worktree_lane_claim_helper_full_temp_file=$FULL_LANE_STATE_FILE"

if [[ "$real_lane_state_unchanged" != "true" ]]; then
    echo "test-worktree-lane-claim-helper: real dev-state/worktree-state.md changed"
    exit 1
fi

bash "$CONSISTENCY_HELPER" >/dev/null
bash "$TEST_SCRIPT" >/dev/null

echo "worktree_lane_claim_helper_post_restore_validation=pass"
echo "test-worktree-lane-claim-helper: PASS temp-ledger claim/release verified; real lane ledger unchanged"
