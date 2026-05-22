# PRD: Lane Claim Doc Coverage 001 Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative-proof helper for the short `doc-coverage-001` negative-proof output-check documentation coverage assertions.

## Context

The current iteration documents `env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh` in `dev-state/worktree-state.md` and adds normal-suite source assertions for that documentation. The next iteration should prove those assertions fail on intentional documentation drift and restore cleanly.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add a focused negative-proof helper with a short Windows-safe filename.
3. The helper temporarily mutates only `dev-state/worktree-state.md` and restores it with `cmp` proof.
4. The helper captures the expected normal-suite failure for the new short checker documentation heading or stable-field assertions.
5. The helper emits stable summary fields for negative exit status, expected failure match, restored match, and post-restore validation.
6. The helper reruns `env/tests/test.sh` after restore and emits a final PASS line.
7. `env/tests/test.sh` asserts the helper source structure but does not run the helper.
8. Verification records helper PASS, normal suite PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, and exactly one pending row for the following handoff.

## Non-goals

- Do not run the focused helper from `env/tests/test.sh`.
- Do not create or modify real worktree lane claims.
- Do not edit global skills.

## Suggested Slice

`lane-claim-doccov-001-output-check-doc-coverage-negative-proof`: add a restore-protected negative proof for the short output-check documentation coverage.
