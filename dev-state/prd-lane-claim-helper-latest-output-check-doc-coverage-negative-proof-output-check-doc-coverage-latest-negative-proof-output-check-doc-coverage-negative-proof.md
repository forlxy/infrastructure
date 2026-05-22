# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative proof that the normal suite fails when the newest focused output checker documentation coverage in `dev-state/worktree-state.md` drifts.

## Context

The current iteration documents `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh` and adds normal-suite assertions for that documentation. The next iteration should prove those assertions fail for a targeted documentation drift and restore the file afterward.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add a focused restore-protected helper under `env/tests/` that backs up `dev-state/worktree-state.md`.
3. The helper mutates the newest documented summary field or PASS line for this checker, runs `env/tests/test.sh`, and captures the expected documentation assertion failure.
4. The helper restores `dev-state/worktree-state.md` with `cmp` proof and reruns the normal suite after restore.
5. `env/tests/test.sh` asserts the helper source structure but does not run it.
6. Verification records normal suite PASS, focused helper PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof`: add restore-protected negative proof for the newest focused output checker documentation coverage.
