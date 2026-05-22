# PRD: Worktree Lane State Consistency Check

## Goal

Add a deterministic consistency check for `dev-state/worktree-state.md` so future `$dev-workflow` iterations can verify that the active lane count, active lane rows, and actual Git worktree state agree before creating, resuming, merging, cleaning, or deleting lane state.

## Context

The repository now has a main-branch lane ledger, lane protocol assertions, HEAD readiness gate, and negative proof for readiness drift. Live Git worktrees are still blocked because `master` is unborn, but the state file itself remains the recovery source of truth for subagent and future worktree lanes.

The next hardening step is to make ledger consistency deterministic instead of relying on manual inspection.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies the smallest repo-local consistency helper or structural assertions.
3. The check verifies `Active lane count` matches active lane rows in the Required Lane Fields table.
4. The check treats the `_none_` placeholder row as zero active lanes.
5. The check records or verifies `git worktree list --porcelain` when comparing ledger state to Git state.
6. The check reports no active lanes and only the main worktree while `HEAD` is unborn.
7. The check does not create commits, branches, or worktrees.
8. Verification records helper syntax PASS if a helper is added, focused helper PASS, normal suite PASS, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not change the queue schema.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-state-consistency-check`: add a deterministic helper or structural checks for the lane ledger, verify current zero-lane/unborn-HEAD state, record evidence, and create the next PRD handoff.

