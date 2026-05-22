# PRD: Lane Claim Doc Coverage 001 Output Check Documentation Coverage

## Goal

Document the short focused output checker for the `doc-coverage-001` negative-proof helper and add normal-suite assertions for that documentation.

## Context

The current iteration adds `env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh`. The next iteration should record its opt-in runtime contract in `dev-state/worktree-state.md` without adding the checker to the normal suite.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/worktree-state.md` documents the focused checker path and opt-in command.
3. Documentation states the checker must run serially from other `dev-state/worktree-state.md` readers and is not run by `env/tests/test.sh`.
4. Documentation records the four stable helper summary fields and exact expected values.
5. Documentation records the helper final PASS line and checker final PASS line.
6. `env/tests/test.sh` asserts the documentation source structure but does not run the focused checker.
7. Verification records focused checker PASS when run serially, normal suite PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, and exactly one pending row for the following handoff.

## Non-goals

- Do not run the focused checker from `env/tests/test.sh`.
- Do not create or modify real worktree lane claims.
- Do not edit global skills.

## Suggested Slice

`lane-claim-doccov-001-output-check-doc-coverage`: document the short focused checker output contract and add normal-suite documentation assertions.
