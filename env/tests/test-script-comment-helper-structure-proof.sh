#!/usr/bin/env bash
# Repeatable negative proof for test.sh comment_lines helper structure.
#
# test.sh derives repository paths from its own location, so this helper uses a
# real-file backup/restore flow instead of running a relocated temporary copy.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"

TMP_DIR="$(mktemp -d)"
BACKUP="$TMP_DIR/test.sh.original"
cp "$TEST_SCRIPT" "$BACKUP"

restore_test_script() {
    cp "$BACKUP" "$TEST_SCRIPT"
}

cleanup() {
    restore_test_script
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

mutate_case() {
    local case_name="$1"
    local mutated_file="$TMP_DIR/$case_name.test.sh"

    case "$case_name" in
        definition)
            awk '
                $0 == "comment_lines() {" { print "comment_lines () {"; next }
                { print }
            ' "$TEST_SCRIPT" > "$mutated_file"
            ;;
        usage)
            awk '
                $0 == "test_script_comments=\"$(comment_lines \"$0\")\"" {
                    print "test_script_comments=\"$(comment_lines \"$SCRIPT_DIR/test.sh\")\""
                    next
                }
                { print }
            ' "$TEST_SCRIPT" > "$mutated_file"
            ;;
        *)
            echo "test-script-comment-helper-structure-proof: unknown case $case_name"
            exit 1
            ;;
    esac

    cp "$mutated_file" "$TEST_SCRIPT"
}

run_case() {
    local case_name="$1"
    local expected_message="$2"
    local status
    local output
    local expected_match

    restore_test_script
    mutate_case "$case_name"

    if cmp -s "$BACKUP" "$TEST_SCRIPT"; then
        echo "test-script-comment-helper-structure-proof: $case_name mutation did not change test.sh"
        exit 1
    fi

    set +e
    output="$(bash "$TEST_SCRIPT" 2>&1)"
    status=$?
    set -e

    if grep -q "$expected_message" <<< "$output"; then
        expected_match="true"
    else
        expected_match="false"
    fi

    echo "test-script-comment-helper-structure-proof: $case_name-output-begin"
    printf '%s\n' "$output"
    echo "test-script-comment-helper-structure-proof: $case_name-output-end"
    echo "${case_name}_exit_status=$status"
    echo "${case_name}_expected_failure_match=$expected_match"

    restore_test_script

    if [[ "$status" -eq 0 ]]; then
        echo "test-script-comment-helper-structure-proof: expected $case_name proof to fail"
        exit 1
    fi

    if [[ "$expected_match" != "true" ]]; then
        echo "test-script-comment-helper-structure-proof: expected $case_name failure message was not found"
        exit 1
    fi
}

run_case \
    "definition" \
    "Test script 定义 comment_lines helper"

run_case \
    "usage" \
    "Test script 使用 comment_lines 读取自身注释"

restore_test_script

if cmp -s "$BACKUP" "$TEST_SCRIPT"; then
    restored_match="true"
else
    restored_match="false"
fi

echo "test-script-comment-helper-structure-proof: summary"
echo "restored_match=$restored_match"

if [[ "$restored_match" != "true" ]]; then
    echo "test-script-comment-helper-structure-proof: test.sh was not restored"
    exit 1
fi

echo "test-script-comment-helper-structure-proof: PASS expected failures captured; test.sh restored"
