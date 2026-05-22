# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused opt-in output contract checker for the newest restore-protected documentation negative-proof helper.

## Context

The current iteration adds `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.sh`. The next iteration should verify that helper's runtime output remains stable without adding it to the normal suite.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add a focused checker under `env/tests/` that runs the newest helper and captures its output.
3. The checker validates the helper's stable summary fields for exit status, expected failure match, restored match, and post-restore validation.
4. The checker validates the helper's final PASS line.
5. `env/tests/test.sh` asserts the checker source structure but does not run it.
6. Verification records normal suite PASS, focused checker PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, current `HEAD` readiness, and exactly one pending row for the following handoff.

## Supersession Note

Earlier generated PRDs in this recursive chain expected `git rev-parse --verify HEAD` to fail because `master` was unborn. That condition was superseded by `dev-state/prd-worktree-head-baseline-unblock.md` and the committed baseline. This slice verifies the current repository contract instead: `HEAD` is ready and live worktree/subagent lanes are permitted after a tracked main-ledger claim.

## Non-goals

- Do not create another initial commit.
- Do not create live Git worktrees unless `HEAD` is ready and the lane is tracked in `dev-state/worktree-state.md`.
- Do not create untracked or unrecorded real lane state.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check`: add focused output checker for the latest restore-protected documentation negative-proof helper.
