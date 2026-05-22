# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a repeatable negative proof that the normal suite fails when `dev-state/worktree-state.md` stops documenting the lane claim helper documentation negative-proof output checker contract.

## Context

The documentation coverage slice makes `dev-state/worktree-state.md` the operator source for discovering the opt-in output checker. A follow-up helper should prove the new documentation assertions are active by temporarily mutating a restore-protected copy of the real documentation, capturing the expected normal-suite failure, and restoring the file.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused helper mutates the output-checker documentation only in a controlled restore-protected path.
3. The helper captures the expected `[FAIL]` from `env/tests/test.sh` when a required output-checker documentation line is removed or changed.
4. The helper restores `dev-state/worktree-state.md` and proves the restored normal suite passes.
5. The helper does not create commits, branches, live Git worktrees, or real lane claims.
6. Verification records syntax PASS, focused helper PASS, normal suite PASS after restore, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`: add a repeatable documentation negative-proof helper for the output-checker documentation contract.
