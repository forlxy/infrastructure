#!/usr/bin/env bash
# Focused runtime contract check for queue-negative-proof.sh output.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HELPER_SCRIPT="$SCRIPT_DIR/queue-negative-proof.sh"

output="$(bash "$HELPER_SCRIPT")"

require_line() {
    local pattern="$1"
    local name="$2"

    if grep -qE "$pattern" <<< "$output"; then
        echo "queue-negative-proof-output-check: PASS $name"
    else
        echo "queue-negative-proof-output-check: missing $name"
        echo "queue-negative-proof-output-check: helper-output-begin"
        printf '%s\n' "$output"
        echo "queue-negative-proof-output-check: helper-output-end"
        exit 1
    fi
}

require_line '^source_pending_count=1$' "source_pending_count"
require_line '^broken_copy_pending_count=0$' "broken_copy_pending_count"
require_line '^validator_exit_status=1$' "validator_exit_status"
require_line '^expected_failure_match=true$' "expected_failure_match"
require_line '^real_queue_pending_count=1$' "real_queue_pending_count"
require_line '^queue-negative-proof: validator-output-begin$' "validator-output-begin"
require_line '^queue-negative-proof: validator-output-end$' "validator-output-end"

echo "queue-negative-proof-output-check: PASS output contract verified"

