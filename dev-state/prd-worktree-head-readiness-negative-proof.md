# PRD: Worktree HEAD Readiness Negative Proof

## Goal

Add a deterministic negative proof for the worktree HEAD readiness gate so future changes can prove the normal structural suite fails if the readiness helper stops reporting the required blocked-unborn-HEAD contract.

## Context

`env/tests/worktree-head-readiness.sh` now reports current Git readiness without creating commits, branches, or worktrees. While the repository still has unborn `master`, the helper must keep reporting `blocked_unborn_head`, the `git rev-parse --verify HEAD` result, the current worktree porcelain listing, and the `dev-state/worktree-state.md` lane protocol pointer.

The next hardening step is to prove that the structural assertions added to `env/tests/test.sh` actually fail when the helper drifts.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies the smallest opt-in negative-proof helper or equivalent artifact.
3. The negative proof mutates only a temporary copy or restores the real helper before exit.
4. The negative proof removes or changes one required readiness contract field, such as `blocked_unborn_head`, `git rev-parse --verify HEAD`, or `read_only_no_commits_branches_or_worktrees`.
5. The negative proof runs `env/tests/test.sh` and captures the expected readiness-helper assertion failure.
6. The negative proof verifies the real helper is restored byte-for-byte if the real helper is temporarily mutated.
7. The negative proof remains opt-in and is not invoked by `env/tests/test.sh`.
8. Verification records helper syntax PASS if a helper is added, focused negative-proof PASS, normal suite PASS after restore, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not change the queue schema.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-head-readiness-negative-proof`: add an opt-in negative-proof helper for the readiness gate, verify expected failure capture plus restore, record evidence, and create the next PRD handoff.

