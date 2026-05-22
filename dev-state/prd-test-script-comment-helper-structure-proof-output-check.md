# PRD: Test Script Comment Helper Structure Proof Output Check

## Goal

Add a focused runtime output checker for `env/tests/test-script-comment-helper-structure-proof.sh`.

## Context

`test-script-comment-helper-structure-proof-script` added a repeatable helper that proves the `comment_lines` helper-structure assertions fail for definition and usage drift while restoring `env/tests/test.sh`. The helper now emits stable status and restore fields, but no focused checker asserts that output contract.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused Bash checker under `env/tests/` runs `test-script-comment-helper-structure-proof.sh`.
3. The checker requires `definition_exit_status=1` and `definition_expected_failure_match=true`.
4. The checker requires `usage_exit_status=1` and `usage_expected_failure_match=true`.
5. The checker requires `restored_match=true` and the helper PASS line.
6. Evidence records checker output, syntax checks, and a final passing real-queue test.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a shell linter dependency.
- Do not duplicate the full negative-proof implementation inside the checker.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-output-check`: add a small checker for the proof helper output, run it with the normal suite, record evidence, and create the next PRD handoff.

