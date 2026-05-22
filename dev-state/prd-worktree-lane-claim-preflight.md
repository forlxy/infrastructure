# PRD: Worktree Lane Claim Preflight

## Goal

Add a deterministic preflight check for claiming a worktree/subagent lane so future `$dev-workflow` iterations can decide whether a lane may be claimed, whether capacity remains under four active lanes, and whether a Git worktree lane is blocked by the current unborn `HEAD`.

## Context

The repository now has a lane ledger, workflow protocol assertions, HEAD readiness checks, lane-state consistency checks, and negative proofs for drift. Live Git worktree creation remains blocked because `master` is unborn, but a claim preflight can still make the next decision explicit before any lane state mutation.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies the smallest read-only preflight helper or structural assertions.
3. The preflight runs or verifies the lane-state consistency check before reporting claim readiness.
4. The preflight reports current active lane count, maximum active lanes, and remaining lane capacity.
5. The preflight reports subagent-only lane claim readiness when capacity remains.
6. The preflight reports Git worktree lane creation as blocked while `HEAD` is unborn.
7. The preflight does not create commits, branches, Git worktrees, or lane-state claims.
8. Verification records helper syntax PASS if added, focused helper PASS, normal suite PASS, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-preflight`: add a read-only helper that reports claim readiness from lane-state consistency, capacity, and HEAD readiness, then record evidence and create the next PRD handoff.
