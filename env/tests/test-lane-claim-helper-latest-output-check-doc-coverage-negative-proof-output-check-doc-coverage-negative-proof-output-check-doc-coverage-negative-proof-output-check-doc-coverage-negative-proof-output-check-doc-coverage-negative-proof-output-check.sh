#!/usr/bin/env bash
# Focused runtime contract check for the latest short output-check documentation coverage negative-proof output checker documentation coverage negative-proof helper.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HELPER_SCRIPT="$SCRIPT_DIR/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh"

output="$(bash "$HELPER_SCRIPT" 2>&1)"

require_line() {
    local expected="$1"
    local name="$2"

    if grep -qF -- "$expected" <<< "$output"; then
        echo "test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS $name"
    else
        echo "test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: missing $name"
        echo "test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: helper-output-begin"
        printf '%s\n' "$output"
        echo "test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: helper-output-end"
        exit 1
    fi
}

require_line "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1" "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status"
require_line "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_expected_failure_match=true" "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_expected_failure_match"
require_line "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_restored_match=true" "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_restored_match"
require_line "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_post_restore_validation=pass" "lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_post_restore_validation"
require_line "test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored" "helper-pass"

echo "test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified"
