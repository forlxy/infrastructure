# PRD: Worktree Lane Claim Helper Documentation Coverage

## Goal

Document the lane claim helper in the repo-local lane workflow so future `$dev-workflow` iterations know when to use it, how to keep real-ledger mutations controlled, and how to verify temp-ledger transactions before live subagent lanes are claimed.

## Context

The claim helper adds deterministic lane-state transactions, but the current lane ledger and workflow docs do not yet name the helper as the preferred path. A follow-up documentation slice should make the helper discoverable and add structural checks so the documentation does not drift.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/worktree-state.md` documents `env/tests/worktree-lane-claim-helper.sh` as the preferred claim/release helper for subagent-only lane state.
3. The docs describe using `FRASTRUCTURE_LANE_STATE_FILE` for temp-ledger verification before mutating the real ledger.
4. The docs preserve the unborn-HEAD constraint: no live Git worktree creation until `HEAD` exists and commit permission is explicit.
5. `env/tests/test.sh` asserts the new documentation references the helper path, claim action, release action, temp override, and real-ledger caution.
6. Verification records syntax PASS, normal suite PASS, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md` during verification.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-coverage`: document the helper in the lane ledger/workflow docs and add structural tests that keep those references in sync.
