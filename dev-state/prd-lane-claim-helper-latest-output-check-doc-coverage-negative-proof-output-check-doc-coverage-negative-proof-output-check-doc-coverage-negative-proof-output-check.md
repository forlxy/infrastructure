# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output checker for `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` so the helper's stable output contract cannot silently drift.

## Context

The newest helper is opt-in and restore-protected because it temporarily mutates `dev-state/worktree-state.md`. Its summary lines are intended to be consumed by a focused checker, while `env/tests/test.sh` should continue to assert source structure only.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add an opt-in focused output checker under `env/tests/` that runs `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` and captures its output.
3. The checker verifies the helper output lines for exit status, expected failure match, restored match, post-restore validation, and helper PASS.
4. The checker emits its own final PASS line.
5. `env/tests/test.sh` asserts the checker source structure but does not run it.
6. Verification records normal suite PASS, focused checker PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check`: add the focused output checker for the newest restore-protected documentation negative proof helper.

