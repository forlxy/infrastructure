#!/usr/bin/env bash
# Repeatable negative proof for the dev-workflow queue validator.
#
# This script avoids PowerShell-to-Bash inline quoting by doing all queue-copy,
# mutation, and validation work inside Bash.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
QUEUE_FILE="$ROOT_DIR/dev-state/work-queue.md"

pending_count() {
    awk -F'|' 'NR > 4 { status=$5; gsub(/^[ \t]+|[ \t]+$/, "", status); if (status == "pending") count++ } END { print count + 0 }' "$1"
}

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

BROKEN_QUEUE="$TMP_DIR/work-queue-no-pending.md"
cp "$QUEUE_FILE" "$BROKEN_QUEUE"

before_count="$(pending_count "$BROKEN_QUEUE")"
if [[ "$before_count" != "1" ]]; then
    echo "queue-negative-proof: expected source queue copy to start with 1 pending row, got $before_count"
    exit 1
fi

awk -F'|' '
    BEGIN { OFS = "|" }
    NR > 4 {
        status = $5
        gsub(/^[ \t]+|[ \t]+$/, "", status)
        if (status == "pending") {
            sub(/pending/, "done", $5)
        }
    }
    { print }
' "$BROKEN_QUEUE" > "$BROKEN_QUEUE.next"
mv "$BROKEN_QUEUE.next" "$BROKEN_QUEUE"

after_count="$(pending_count "$BROKEN_QUEUE")"
if [[ "$after_count" != "0" ]]; then
    echo "queue-negative-proof: expected broken queue copy to have 0 pending rows, got $after_count"
    exit 1
fi

set +e
negative_output="$(FRASTRUCTURE_QUEUE_FILE="$BROKEN_QUEUE" bash "$TEST_SCRIPT" 2>&1)"
negative_status=$?
set -e

if grep -q "Work queue 有且仅有一个 pending 下一轮需求" <<< "$negative_output"; then
    expected_failure_match="true"
else
    expected_failure_match="false"
fi

real_count="$(pending_count "$QUEUE_FILE")"

echo "queue-negative-proof: summary"
echo "source_pending_count=$before_count"
echo "broken_copy_pending_count=$after_count"
echo "validator_exit_status=$negative_status"
echo "expected_failure_match=$expected_failure_match"
echo "real_queue_pending_count=$real_count"
echo "queue-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "queue-negative-proof: validator-output-end"

if [[ "$negative_status" -eq 0 ]]; then
    echo "queue-negative-proof: expected queue validation to fail for zero-pending queue"
    exit 1
fi

if [[ "$expected_failure_match" != "true" ]]; then
    echo "queue-negative-proof: expected pending-count failure message was not found"
    exit 1
fi

if [[ "$real_count" != "1" ]]; then
    echo "queue-negative-proof: real queue pending count changed unexpectedly: $real_count"
    exit 1
fi

echo "queue-negative-proof: PASS expected failure captured; real queue still has 1 pending row"
