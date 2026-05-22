# PRD: Worktree Lane Claim Preflight Negative Proof

## Goal

Add a deterministic negative proof for `env/tests/worktree-lane-claim-preflight.sh` so future `$dev-workflow` iterations can prove the preflight blocks additional lane claims when capacity is full, without mutating the real lane ledger or creating Git worktrees.

## Context

The lane-claim preflight reports current active lanes, maximum capacity, remaining capacity, subagent-only readiness, and Git worktree blockers. The current real ledger has zero active lanes, so the positive preflight should report subagent-only claim readiness. The next hardening step is to prove the same helper refuses a fifth active lane when a temporary ledger copy already has four active lanes.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies the smallest opt-in helper or temporary-lane-state strategy.
3. The proof mutates only a temporary copy of `dev-state/worktree-state.md`.
4. The temporary ledger has `Active lane count: 4` and four active lane rows.
5. The preflight reports `remaining_lane_capacity=0`.
6. The preflight reports `subagent_only_lane_claim_ready=false` with `subagent_only_lane_claim_blocker=capacity_full`.
7. The proof verifies the real `dev-state/worktree-state.md` is restored or unchanged.
8. The proof does not create commits, branches, Git worktrees, or lane-state claims.
9. Verification records helper syntax PASS, focused negative-proof PASS, normal suite PASS after the proof, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-preflight-negative-proof`: add an opt-in temporary-ledger proof that capacity-full state blocks new lane claims, then record evidence and create the next PRD handoff.
