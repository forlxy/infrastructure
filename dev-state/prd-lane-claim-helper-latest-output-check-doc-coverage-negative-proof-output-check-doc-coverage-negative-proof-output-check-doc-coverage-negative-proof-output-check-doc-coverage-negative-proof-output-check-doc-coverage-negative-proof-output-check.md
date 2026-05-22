# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused opt-in output contract checker for the newest restore-protected documentation negative-proof helper.

## Context

The current iteration adds `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh`. The next iteration should verify that helper's runtime output remains stable without adding it to the normal suite.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add a focused checker under `env/tests/` that runs the newest helper and captures its output.
3. The checker validates the helper's stable summary fields for exit status, expected failure match, restored match, and post-restore validation.
4. The checker validates the helper's final PASS line.
5. `env/tests/test.sh` asserts the checker source structure but does not run it.
6. Verification records normal suite PASS, focused checker PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check`: add the focused output contract checker for the latest restore-protected documentation negative-proof helper.
