#!/usr/bin/env bash
# Focused runtime contract check for test-script-comment-helper-structure-proof.sh output.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HELPER_SCRIPT="$SCRIPT_DIR/test-script-comment-helper-structure-proof.sh"

output="$(bash "$HELPER_SCRIPT")"

require_line() {
    local pattern="$1"
    local name="$2"

    if grep -qE "$pattern" <<< "$output"; then
        echo "test-script-comment-helper-structure-proof-output-check: PASS $name"
    else
        echo "test-script-comment-helper-structure-proof-output-check: missing $name"
        echo "test-script-comment-helper-structure-proof-output-check: helper-output-begin"
        printf '%s\n' "$output"
        echo "test-script-comment-helper-structure-proof-output-check: helper-output-end"
        exit 1
    fi
}

require_line '^definition_exit_status=1$' "definition_exit_status"
require_line '^definition_expected_failure_match=true$' "definition_expected_failure_match"
require_line '^usage_exit_status=1$' "usage_exit_status"
require_line '^usage_expected_failure_match=true$' "usage_expected_failure_match"
require_line '^restored_match=true$' "restored_match"
require_line '^test-script-comment-helper-structure-proof: PASS expected failures captured; test.sh restored$' "helper-pass"

echo "test-script-comment-helper-structure-proof-output-check: PASS output contract verified"

