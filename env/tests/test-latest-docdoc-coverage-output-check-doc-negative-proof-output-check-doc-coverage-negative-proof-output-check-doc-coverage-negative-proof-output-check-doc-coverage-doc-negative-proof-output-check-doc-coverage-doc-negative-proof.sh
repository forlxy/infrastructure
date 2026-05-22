#!/usr/bin/env bash
# Negative proof for the latest DocDoc coverage output-check documentation coverage documentation assertion.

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

SOURCE_BULLET='- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_exit_status=`'
BROKEN_BULLET='- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_status=`'
EXPECTED_LABEL='Queue validation 文档说明 latest DocDoc coverage output check doc negative proof output check doc coverage negative proof output check doc coverage negative proof doc exit status'

if ! grep -qF -- "$SOURCE_BULLET" "$DOC_FILE"; then
    echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: expected source doc to contain latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_exit_status= bullet"
    exit 1
fi

awk -v source="$SOURCE_BULLET" -v broken="$BROKEN_BULLET" '
    $0 == source { print broken; next }
    { print }
' "$DOC_FILE" > "$TMP_DIR/queue-validation.md.broken"
cp "$TMP_DIR/queue-validation.md.broken" "$DOC_FILE"

if cmp -s "$BACKUP" "$DOC_FILE"; then
    echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: mutation did not change queue-validation.md"
    exit 1
fi

set +e
negative_output="$(bash "$TEST_SCRIPT" 2>&1)"
negative_status=$?
set -e

if grep -qF -- "$EXPECTED_LABEL" <<< "$negative_output"; then
    expected_failure_match="true"
else
    expected_failure_match="false"
fi

echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: validator-output-end"
echo "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_exit_status=$negative_status"
echo "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_expected_failure_match=$expected_failure_match"

restore_doc

if cmp -s "$BACKUP" "$DOC_FILE"; then
    latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match="true"
else
    latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match="false"
fi

echo "latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match=$latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match"

if [[ "$negative_status" -eq 0 ]]; then
    echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: expected documentation validation to fail"
    exit 1
fi

if [[ "$expected_failure_match" != "true" ]]; then
    echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: expected latest DocDoc coverage output-check documentation coverage documentation failure was not found"
    exit 1
fi

if [[ "$latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match" != "true" ]]; then
    echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: queue-validation.md was not restored"
    exit 1
fi

bash "$TEST_SCRIPT" >/dev/null

echo "test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected failure captured; queue-validation.md restored"
