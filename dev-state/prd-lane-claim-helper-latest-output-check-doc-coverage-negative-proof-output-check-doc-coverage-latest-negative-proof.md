# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof

## Goal

Add a restore-protected negative proof that normal suite fails when the newest focused output-check documentation coverage in `dev-state/worktree-state.md` drifts.

## Context

The current iteration documents `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` in `dev-state/worktree-state.md`. The next iteration should prove those normal-suite assertions fail if the newest documented field is removed or renamed.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add an opt-in restore-protected helper under `env/tests/` that backs up `dev-state/worktree-state.md`, mutates the newest documented field, and restores the file on exit.
3. The helper captures the expected normal-suite failure label for the newest documentation assertion.
4. The helper proves restoration with `cmp`, reruns the normal suite after restore, and emits stable summary fields.
5. `env/tests/test.sh` asserts the helper source structure but does not run it.
6. Verification records normal suite PASS, focused helper PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof`: add restore-protected documentation drift proof for the newest checker documentation.
