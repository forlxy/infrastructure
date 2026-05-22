# PRD: Worktree Lane Claim Helper

## Goal

Add a deterministic helper for claiming and releasing subagent-only lane rows in the lane ledger so future `$dev-workflow` iterations can mutate lane state through a repeatable transaction instead of hand-editing `dev-state/worktree-state.md`.

## Context

The repository has a lane ledger, consistency checks, HEAD readiness checks, and claim preflight checks. Live Git worktree creation is still blocked by unborn `master`, but subagent-only lane state can be made safer by introducing a helper that updates a ledger file and can be verified against temporary copies before real lane claims are used.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies the smallest helper interface for claiming and releasing subagent-only lanes.
3. The helper supports a lane-state file override so verification can mutate only a temporary ledger copy.
4. The helper refuses a claim when the ledger already has four active lanes.
5. The helper writes a complete active lane row with required fields when capacity remains.
6. The helper updates `Active lane count` consistently with active table rows.
7. The helper can release or archive the claimed temporary lane and restore the active lane count.
8. Verification proves the real `dev-state/worktree-state.md` is unchanged.
9. Verification records helper syntax PASS, focused temp-ledger claim/release PASS, normal suite PASS, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md` during verification.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper`: add a temp-ledger-verified helper for subagent-only lane claim and release transactions, then record evidence and create the next PRD handoff.
