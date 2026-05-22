#!/usr/bin/env bash
# Focused runtime contract check for the latest short-path output-check doc negative-proof doc helper.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HELPER_SCRIPT="$SCRIPT_DIR/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh"

output="$(bash "$HELPER_SCRIPT" 2>&1)"

require_line() {
    local expected="$1"
    local name="$2"

    if grep -qF -- "$expected" <<< "$output"; then
        echo "test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check: PASS $name"
    else
        echo "test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check: missing $name"
        echo "test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check: helper-output-begin"
        printf '%s\n' "$output"
        echo "test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check: helper-output-end"
        exit 1
    fi
}

require_line "latest_doc_output_check_doc_negative_doc_doc_doc_exit_status=1" "latest_doc_output_check_doc_negative_doc_doc_doc_exit_status"
require_line "latest_doc_output_check_doc_negative_doc_doc_doc_expected_failure_match=true" "latest_doc_output_check_doc_negative_doc_doc_doc_expected_failure_match"
require_line "latest_doc_output_check_doc_negative_doc_doc_doc_restored_match=true" "latest_doc_output_check_doc_negative_doc_doc_doc_restored_match"
require_line "test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof: PASS expected failure captured; queue-validation.md restored" "helper-pass"

echo "test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check: PASS output contract verified"
