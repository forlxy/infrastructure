# PRD: Worktree Lane Claim Helper Documentation Negative Proof

## Goal

Add an opt-in negative proof that demonstrates the normal suite fails when the lane claim helper documentation drifts from the required helper path, claim/release actions, temp-ledger override, or real-ledger caution.

## Context

The documentation coverage slice makes `dev-state/worktree-state.md` the operator source for using `env/tests/worktree-lane-claim-helper.sh`. The next slice should prove those assertions are not passive checks by temporarily mutating a copy or restored target and capturing the expected normal-suite failure.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused helper mutates documentation only in a controlled temporary or restore-protected path.
3. The helper captures the expected `[FAIL]` from `env/tests/test.sh` when a required lane claim helper documentation reference is removed.
4. The helper restores the real docs and proves the restored normal suite passes.
5. The helper does not create commits, branches, live Git worktrees, or real lane claims.
6. Verification records syntax PASS, focused helper PASS, normal suite PASS after restore, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof`: add a repeatable documentation negative-proof helper for the lane claim helper docs and keep the normal suite restored afterward.
