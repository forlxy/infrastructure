# PRD: Lane Claim Documentation Coverage 001 Negative Proof

## Goal

Add a repeatable negative-proof helper for the newest lane claim latest output-check documentation coverage assertions.

## Context

The previous iteration documented `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` in `dev-state/worktree-state.md` and added normal-suite source assertions. The next iteration should prove those assertions fail for intentional documentation drift and restore the real documentation afterward.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add a focused restore-protected helper with a short Windows-safe filename.
3. The helper temporarily mutates a copy-backed `dev-state/worktree-state.md` field for the newest checker documentation.
4. The helper captures the expected `env/tests/test.sh` documentation assertion failure.
5. The helper restores `dev-state/worktree-state.md`, confirms the restore with `cmp`, and reruns the normal suite after restore.
6. The helper emits stable summary fields for exit status, expected failure match, restored match, and post-restore validation.
7. Verification records helper PASS, normal suite PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, and exactly one pending row for the following handoff.

## Non-goals

- Do not run the new focused helper from `env/tests/test.sh`.
- Do not create or modify real worktree lane claims.
- Do not edit global skills.

## Suggested Slice

`lane-claim-doccov-001-negative-proof`: prove the newest worktree-state documentation assertions fail on intentional drift and restore cleanly.
