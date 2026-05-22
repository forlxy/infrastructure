#!/usr/bin/env bash
# Repeatable negative proof for latest documentation assertion coverage.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
DOC_FILE="$ROOT_DIR/dev-state/queue-validation.md"

TMP_DIR="$(mktemp -d)"
BACKUP="$TMP_DIR/queue-validation.md.original"
cp "$DOC_FILE" "$BACKUP"

restore_doc() {
    cp "$BACKUP" "$DOC_FILE"
}

cleanup() {
    restore_doc
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

if ! grep -q '^[-] `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status`$' "$DOC_FILE"; then
    echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: expected source doc to contain doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status bullet"
    exit 1
fi

awk '
    $0 == "- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status`" { print "- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_status`"; next }
    { print }
' "$DOC_FILE" > "$TMP_DIR/queue-validation.md.broken"
cp "$TMP_DIR/queue-validation.md.broken" "$DOC_FILE"

if cmp -s "$BACKUP" "$DOC_FILE"; then
    echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: mutation did not change queue-validation.md"
    exit 1
fi

set +e
negative_output="$(bash "$TEST_SCRIPT" 2>&1)"
negative_status=$?
set -e

if grep -q "Queue validation 文档说明 comment helper proof doc negative proof doc negative proof doc negative proof doc negative proof doc negative proof doc negative proof doc negative proof doc negative proof exit status" <<< "$negative_output"; then
    expected_failure_match="true"
else
    expected_failure_match="false"
fi

echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: validator-output-end"
echo "doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_exit_status=$negative_status"
echo "doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match=$expected_failure_match"

restore_doc

if cmp -s "$BACKUP" "$DOC_FILE"; then
    doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match="true"
else
    doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match="false"
fi

echo "doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match=$doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match"

if [[ "$negative_status" -eq 0 ]]; then
    echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: expected documentation validation to fail"
    exit 1
fi

if [[ "$expected_failure_match" != "true" ]]; then
    echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: expected doc-negative-doc-doc-doc-doc-doc-doc-doc-doc-exit-status documentation failure was not found"
    exit 1
fi

if [[ "$doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match" != "true" ]]; then
    echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: queue-validation.md was not restored"
    exit 1
fi

echo "test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof: PASS expected failure captured; queue-validation.md restored"
