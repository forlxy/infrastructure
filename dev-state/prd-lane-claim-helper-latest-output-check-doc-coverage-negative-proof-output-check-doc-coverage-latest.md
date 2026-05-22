# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest

## Goal

Document the newest focused output checker in `dev-state/worktree-state.md` and add normal-suite assertions for that documentation.

## Context

The current iteration adds `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`. The next iteration should document how to run it, what stable output it verifies, and why it remains opt-in.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/worktree-state.md` documents the checker path, opt-in usage, serial guidance, normal-suite separation, checked helper summary fields, helper PASS line, and checker PASS line.
3. `env/tests/test.sh` asserts the documentation without running the checker.
4. Verification records normal suite PASS, focused checker PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest`: document the focused checker and add source documentation assertions.
