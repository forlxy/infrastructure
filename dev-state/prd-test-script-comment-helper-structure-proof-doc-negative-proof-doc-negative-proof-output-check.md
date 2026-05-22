# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Output Check

## Goal

Add a focused runtime output checker for `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.sh`.

## Context

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-script` added a repeatable helper that proves the newest documentation assertions fail when `doc_negative_exit_status` documentation drifts, then restores `dev-state/queue-validation.md`. The helper emits stable status and restore fields, but no focused checker asserts that output contract.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused Bash checker under `env/tests/` runs `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.sh`.
3. The checker requires `doc_negative_doc_exit_status=1` and `doc_negative_doc_expected_failure_match=true`.
4. The checker requires `doc_negative_doc_restored_match=true`.
5. The checker requires the helper PASS line.
6. Evidence records checker output, syntax checks, focused output checkers, and a final passing real-queue test.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not duplicate the full documentation negative-proof implementation inside the checker.
- Do not change helper behavior.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check`: add a focused checker for the newest documentation negative-proof helper output, verify it with the normal suite and existing focused checks, record evidence, and create the next PRD handoff.

