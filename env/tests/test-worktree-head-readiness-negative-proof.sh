#!/usr/bin/env bash
# Negative proof for worktree HEAD readiness helper assertions.
#
# The normal suite must fail when the readiness helper stops reporting the
# blocked-unborn-HEAD contract required before live worktree lanes are allowed.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
READINESS_HELPER="$SCRIPT_DIR/worktree-head-readiness.sh"

TMP_DIR="$(mktemp -d)"
BACKUP="$TMP_DIR/worktree-head-readiness.sh.original"
cp "$READINESS_HELPER" "$BACKUP"

restore_readiness_helper() {
    cp "$BACKUP" "$READINESS_HELPER"
}

cleanup() {
    restore_readiness_helper
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

SOURCE_PHRASE='blocked_unborn_head'
BROKEN_PHRASE='blocked_head_missing_contract'
EXPECTED_LABEL='Worktree HEAD readiness helper 报告 unborn HEAD 阻塞状态'

if ! awk -v source="$SOURCE_PHRASE" '
    index($0, source) { found = 1 }
    END { exit found ? 0 : 1 }
' "$READINESS_HELPER"; then
    echo "test-worktree-head-readiness-negative-proof: expected source helper to contain blocked_unborn_head"
    exit 1
fi

awk -v source="$SOURCE_PHRASE" -v broken="$BROKEN_PHRASE" '
    function replace_all(text, source_text, replacement, pos) {
        while ((pos = index(text, source_text)) > 0) {
            text = substr(text, 1, pos - 1) replacement substr(text, pos + length(source_text))
        }
        return text
    }
    {
        print replace_all($0, source, broken)
    }
' "$READINESS_HELPER" > "$TMP_DIR/worktree-head-readiness.sh.broken"
cp "$TMP_DIR/worktree-head-readiness.sh.broken" "$READINESS_HELPER"

if cmp -s "$BACKUP" "$READINESS_HELPER"; then
    echo "test-worktree-head-readiness-negative-proof: mutation did not change worktree-head-readiness.sh"
    exit 1
fi

if awk -v source="$SOURCE_PHRASE" '
    index($0, source) { found = 1 }
    END { exit found ? 0 : 1 }
' "$READINESS_HELPER"; then
    echo "test-worktree-head-readiness-negative-proof: mutation left blocked_unborn_head in helper"
    exit 1
fi

set +e
negative_output="$(bash "$TEST_SCRIPT" 2>&1)"
negative_status=$?
set -e

if awk -v label="$EXPECTED_LABEL" '
    index($0, "[FAIL]") && index($0, label) { found = 1 }
    END { exit found ? 0 : 1 }
' <<< "$negative_output"; then
    expected_failure_match="true"
else
    expected_failure_match="false"
fi

echo "test-worktree-head-readiness-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "test-worktree-head-readiness-negative-proof: validator-output-end"
echo "worktree_head_readiness_negative_exit_status=$negative_status"
echo "worktree_head_readiness_negative_expected_failure_match=$expected_failure_match"

restore_readiness_helper

if cmp -s "$BACKUP" "$READINESS_HELPER"; then
    worktree_head_readiness_negative_restored_match="true"
else
    worktree_head_readiness_negative_restored_match="false"
fi

echo "worktree_head_readiness_negative_restored_match=$worktree_head_readiness_negative_restored_match"

if [[ "$negative_status" -eq 0 ]]; then
    echo "test-worktree-head-readiness-negative-proof: expected readiness helper validation to fail"
    exit 1
fi

if [[ "$expected_failure_match" != "true" ]]; then
    echo "test-worktree-head-readiness-negative-proof: expected readiness helper assertion failure was not found"
    exit 1
fi

if [[ "$worktree_head_readiness_negative_restored_match" != "true" ]]; then
    echo "test-worktree-head-readiness-negative-proof: worktree-head-readiness.sh was not restored"
    exit 1
fi

bash "$TEST_SCRIPT" >/dev/null

echo "test-worktree-head-readiness-negative-proof: PASS expected failure captured; worktree-head-readiness.sh restored"

