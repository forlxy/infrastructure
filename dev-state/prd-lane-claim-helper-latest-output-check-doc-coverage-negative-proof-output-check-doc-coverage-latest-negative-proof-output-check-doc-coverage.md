# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof Output Check Documentation Coverage

## Goal

Document the newest focused output checker in `dev-state/worktree-state.md` and add normal-suite documentation assertions for it.

## Context

The current iteration adds `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh`, an opt-in checker for the newest restore-protected documentation negative-proof helper. The next iteration should document how it is run and what output fields it verifies.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/worktree-state.md` documents the new output checker path.
3. The documentation states the checker is opt-in, must run serially from other `dev-state/worktree-state.md` readers, and is not run by `env/tests/test.sh`.
4. The documentation lists the summary fields and PASS lines asserted by the checker.
5. `env/tests/test.sh` asserts that documentation.
6. Verification records normal suite PASS, focused checker PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage`: document the new focused output checker and add normal-suite assertions for that documentation.
