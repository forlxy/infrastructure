#!/usr/bin/env bash
# Focused runtime contract check for test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh output.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HELPER_SCRIPT="$SCRIPT_DIR/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh"

output="$(bash "$HELPER_SCRIPT")"

require_line() {
    local pattern="$1"
    local name="$2"

    if grep -qE "$pattern" <<< "$output"; then
        echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check: PASS $name"
    else
        echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check: missing $name"
        echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check: helper-output-begin"
        printf '%s\n' "$output"
        echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check: helper-output-end"
        exit 1
    fi
}

require_line '^doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_exit_status=1$' "doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_exit_status"
require_line '^doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match=true$' "doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match"
require_line '^doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match=true$' "doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match"
require_line '^test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: PASS expected failure captured; queue-validation.md restored$' "helper-pass"

echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check: PASS output contract verified"
