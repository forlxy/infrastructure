# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

## Goal

Document the newest focused output checker in `dev-state/worktree-state.md` and cover that documentation from the normal suite.

## Context

The current iteration adds `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`. The next iteration should make its opt-in usage, serial execution requirement, normal-suite separation, checked summary fields, and PASS line discoverable from the main worktree state document.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/worktree-state.md` documents the newest focused checker command and explains that it is opt-in.
3. The documentation states the checker should run serially from other `dev-state/worktree-state.md` readers and is not run by `env/tests/test.sh`.
4. The documentation lists every helper output field and final PASS line that the checker validates.
5. The documentation lists the checker PASS line.
6. `env/tests/test.sh` asserts the documentation coverage without running the focused checker.
7. Verification records normal suite PASS, focused checker PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage`: document the newest focused output checker and add normal-suite documentation assertions.
