# PRD: Worktree Lane State Consistency Negative Proof

## Goal

Add a deterministic negative proof for `env/tests/worktree-lane-state-consistency.sh` so future `$dev-workflow` iterations can prove ledger drift is detected and the real lane state is restored after temporary mutation.

## Context

The lane-state consistency helper now validates `dev-state/worktree-state.md` by comparing `Active lane count`, active rows in the Required Lane Fields table, and `git worktree list --porcelain`. The current repository still has unborn `master`, so live Git worktree creation remains blocked.

The next hardening step is to prove the helper fails when the lane ledger drifts, without creating commits, branches, or worktrees.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies the smallest opt-in helper or mutation strategy.
3. The negative proof mutates only a temporary or restored copy of `dev-state/worktree-state.md`.
4. The proof creates a mismatch between `Active lane count` and active lane table rows.
5. The proof captures the expected consistency-helper failure.
6. The proof restores `dev-state/worktree-state.md` and verifies the restored file matches the original.
7. The proof does not create commits, branches, or Git worktrees.
8. Verification records helper syntax PASS, focused negative-proof PASS, normal suite PASS after restore, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not change the lane ledger schema.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-state-consistency-negative-proof`: add an opt-in negative-proof helper for lane-count drift, verify restore behavior, record evidence, and create the next PRD handoff.
