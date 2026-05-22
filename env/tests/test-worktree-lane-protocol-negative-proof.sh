#!/usr/bin/env bash
# Negative proof for workflow lane protocol assertions.
#
# The normal suite must fail when workflow-orchestrator stops requiring the
# worktree lane ledger to be read before opening or resuming parallel lanes.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(dirname "$SCRIPT_DIR")"
ROOT_DIR="$(dirname "$ENV_DIR")"
TEST_SCRIPT="$SCRIPT_DIR/test.sh"
WORKFLOW_DOC="$ROOT_DIR/env/skills/workflow-orchestrator/SKILL.md"

TMP_DIR="$(mktemp -d)"
BACKUP="$TMP_DIR/workflow-orchestrator.SKILL.md.original"
cp "$WORKFLOW_DOC" "$BACKUP"

restore_workflow_doc() {
    cp "$BACKUP" "$WORKFLOW_DOC"
}

cleanup() {
    restore_workflow_doc
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

SOURCE_PHRASE='Read `dev-state/worktree-state.md` before opening parallel lanes or resuming interrupted lane work'
SOURCE_PHRASE_LOWER='read `dev-state/worktree-state.md` before opening parallel lanes or resuming interrupted lane work'
BROKEN_PHRASE='Read the lane ledger before opening or resuming lane work'
EXPECTED_LABEL='Workflow orchestrator 要求并行或恢复前读取 lane 状态'

if ! awk -v source="$SOURCE_PHRASE" -v source_lower="$SOURCE_PHRASE_LOWER" '
    index($0, source) || index($0, source_lower) { found = 1 }
    END { exit found ? 0 : 1 }
' "$WORKFLOW_DOC"; then
    echo "test-worktree-lane-protocol-negative-proof: expected source workflow doc to contain required lane-read phrase"
    exit 1
fi

awk -v source="$SOURCE_PHRASE" -v source_lower="$SOURCE_PHRASE_LOWER" -v broken="$BROKEN_PHRASE" '
    function replace_all(text, source_text, replacement, pos) {
        while ((pos = index(text, source_text)) > 0) {
            text = substr(text, 1, pos - 1) replacement substr(text, pos + length(source_text))
        }
        return text
    }
    {
        line = $0
        line = replace_all(line, source, broken)
        line = replace_all(line, source_lower, broken)
        print line
    }
' "$WORKFLOW_DOC" > "$TMP_DIR/workflow-orchestrator.SKILL.md.broken"
cp "$TMP_DIR/workflow-orchestrator.SKILL.md.broken" "$WORKFLOW_DOC"

if cmp -s "$BACKUP" "$WORKFLOW_DOC"; then
    echo "test-worktree-lane-protocol-negative-proof: mutation did not change workflow-orchestrator/SKILL.md"
    exit 1
fi

if awk -v source="$SOURCE_PHRASE" -v source_lower="$SOURCE_PHRASE_LOWER" '
    index($0, source) || index($0, source_lower) { found = 1 }
    END { exit found ? 0 : 1 }
' "$WORKFLOW_DOC"; then
    echo "test-worktree-lane-protocol-negative-proof: mutation left required lane-read phrase in workflow doc"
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

echo "test-worktree-lane-protocol-negative-proof: validator-output-begin"
printf '%s\n' "$negative_output"
echo "test-worktree-lane-protocol-negative-proof: validator-output-end"
echo "worktree_lane_protocol_negative_exit_status=$negative_status"
echo "worktree_lane_protocol_negative_expected_failure_match=$expected_failure_match"

restore_workflow_doc

if cmp -s "$BACKUP" "$WORKFLOW_DOC"; then
    worktree_lane_protocol_negative_restored_match="true"
else
    worktree_lane_protocol_negative_restored_match="false"
fi

echo "worktree_lane_protocol_negative_restored_match=$worktree_lane_protocol_negative_restored_match"

if [[ "$negative_status" -eq 0 ]]; then
    echo "test-worktree-lane-protocol-negative-proof: expected workflow protocol validation to fail"
    exit 1
fi

if [[ "$expected_failure_match" != "true" ]]; then
    echo "test-worktree-lane-protocol-negative-proof: expected workflow lane protocol assertion failure was not found"
    exit 1
fi

if [[ "$worktree_lane_protocol_negative_restored_match" != "true" ]]; then
    echo "test-worktree-lane-protocol-negative-proof: workflow-orchestrator/SKILL.md was not restored"
    exit 1
fi

bash "$TEST_SCRIPT" >/dev/null

echo "test-worktree-lane-protocol-negative-proof: PASS expected failure captured; workflow-orchestrator/SKILL.md restored"
