#!/usr/bin/env bash
# Focused runtime contract check for the latest DocDoc coverage output-check documentation coverage documentation negative-proof helper.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HELPER_SCRIPT="$SCRIPT_DIR/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh"

output="$(bash "$HELPER_SCRIPT" 2>&1)"

require_line() {
    local expected="$1"
    local name="$2"

    if grep -qF -- "$expected" <<< "$output"; then
        echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS $name"
    else
        echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: missing $name"
        echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: helper-output-begin"
        printf '%s\n' "$output"
        echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: helper-output-end"
        exit 1
    fi
}

require_line "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_exit_status=1" "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_exit_status"
require_line "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_expected_failure_match=true" "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_expected_failure_match"
require_line "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match=true" "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match"
require_line "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected failure captured; queue-validation.md restored" "helper-pass"

echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified"
