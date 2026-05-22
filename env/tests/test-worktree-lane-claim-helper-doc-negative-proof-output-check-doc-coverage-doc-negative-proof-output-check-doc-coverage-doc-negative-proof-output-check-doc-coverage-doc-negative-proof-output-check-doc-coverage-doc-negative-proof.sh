#!/usr/bin/env bash
# Negative proof for lane claim helper newest output-check documentation coverage assertions.
#
# The normal suite must fail when worktree-state.md stops documenting the
# newest focused output-check helper contract.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
REAL_WORKTREE_STATE_FILE="$ROOT_DIR/dev-state/worktree-state.md"

TMP_DIR="$(mktemp -d)"
BACKUP="$TMP_DIR/worktree-state.md.original"
cp "$REAL_WORKTREE_STATE_FILE" "$BACKUP"

restore_worktree_state() {
    if ! cmp -s "$BACKUP" "$REAL_WORKTREE_STATE_FILE"; then
        cp "$BACKUP" "$REAL_WORKTREE_STATE_FILE"
    fi
}

cleanup() {
    restore_worktree_state
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

SOURCE_PHRASE='worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1'
BROKEN_PHRASE='worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status_drift=1'
EXPECTED_LABEL='Worktree state 记录 doc coverage negative proof output checker doc coverage negative proof output checker doc coverage negative exit status 字段'

if ! awk -v source="$SOURCE_PHRASE" '
    index($0, source) { found = 1 }
    END { exit found ? 0 : 1 }
' "$REAL_WORKTREE_STATE_FILE"; then
    echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: expected source docs to contain newest output checker documentation exit-status field"
    exit 1
fi

awk -v source="$SOURCE_PHRASE" -v broken="$BROKEN_PHRASE" '
    function replace_all(text, source_text, replacement, pos) {
        while ((pos = index(text, source_text)) > 0) {
            text = substr(text, 1, pos - 1) replacement substr(text, pos + length(source_text))
        }
        return text
    }
    {
        print replace_all($0, source, broken)
    }
' "$BACKUP" > "$TMP_DIR/worktree-state.md.broken"
cp "$TMP_DIR/worktree-state.md.broken" "$REAL_WORKTREE_STATE_FILE"

if cmp -s "$BACKUP" "$REAL_WORKTREE_STATE_FILE"; then
    echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: mutation did not change worktree-state.md"
    exit 1
fi

if awk -v source="$SOURCE_PHRASE" '
    index($0, source) { found = 1 }
    END { exit found ? 0 : 1 }
' "$REAL_WORKTREE_STATE_FILE"; then
    echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: mutation left newest output checker documentation exit-status field in docs"
    exit 1
fi

set +e
negative_output="$(bash "$TEST_SCRIPT" 2>&1)"
negative_status=$?
set -e

if awk -v label="$EXPECTED_LABEL" '
    index($0, "[FAIL]") && index($0, label) { found = 1 }
    END { exit found ? 0 : 1 }
' <<< "$negative_output"; then
    expected_failure_match="true"
else
    expected_failure_match="false"
fi

echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: validator-output-end"
echo "worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=$negative_status"
echo "worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=$expected_failure_match"

restore_worktree_state

if cmp -s "$BACKUP" "$REAL_WORKTREE_STATE_FILE"; then
    worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match="true"
else
    worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match="false"
fi

echo "worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=$worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match"

if [[ "$negative_status" -eq 0 ]]; then
    echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: expected documentation validation to fail"
    exit 1
fi

if [[ "$expected_failure_match" != "true" ]]; then
    echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: expected newest output checker documentation assertion failure was not found"
    exit 1
fi

if [[ "$worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match" != "true" ]]; then
    echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: dev-state/worktree-state.md was not restored"
    exit 1
fi

bash "$TEST_SCRIPT" >/dev/null

echo "worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass"
echo "test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored"
