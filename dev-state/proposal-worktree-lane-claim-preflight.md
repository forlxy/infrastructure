# Proposal: Worktree Lane Claim Preflight

## Selected Slice

- PRD: `dev-state/prd-worktree-lane-claim-preflight.md`
- Slice: `worktree-lane-claim-preflight`
- Class: standard
- Owner: main

## Scope

Add one read-only helper that runs the lane-state consistency check first, then reports whether a new subagent-only lane can be claimed and why Git worktree lane creation remains blocked under the current unborn `HEAD`.

## Plan

1. Add `env/tests/worktree-lane-claim-preflight.sh`.
2. Run `env/tests/worktree-lane-state-consistency.sh` before reporting readiness, and include its raw output for diagnosis.
3. Parse active lane count from consistency output and maximum lane capacity from `dev-state/worktree-state.md`.
4. Report remaining capacity and subagent-only lane claim readiness.
5. Report Git worktree lane claim readiness as blocked by `unborn_head` while `HEAD` is invalid.
6. Add normal-suite structural assertions for output fields, consistency-first behavior, and no mutating Git/lane-state operations.
7. Record evidence and queue one next PRD.

## Acceptance Mapping

Criterion | Implementation
--- | ---
Single pending source PRD | Start from `dev-state/prd-worktree-lane-claim-preflight.md`
Smallest read-only helper | Add one preflight helper plus structural assertions
Runs consistency first | Helper invokes `worktree-lane-state-consistency.sh` and emits begin/end raw-output markers
Reports lane counts and capacity | Helper emits `declared_active_lane_count`, `maximum_active_lanes`, and `remaining_lane_capacity`
Reports subagent readiness | Helper emits `subagent_only_lane_claim_ready=true` when consistency passes and capacity remains
Reports unborn HEAD worktree blocker | Helper emits `git_worktree_lane_claim_blocker=unborn_head`
No mutation | Helper emits `lane_state_claim_created=false` and contains no commit, branch, worktree add, or worktree remove command
Verification record | Evidence records focused helper, normal suite, queue proof, Git state, HEAD failure, and pending count

## Review Notes

Self-review focus:

- The helper must not reserve a lane or edit `dev-state/worktree-state.md`.
- Readiness must be derived after the consistency check succeeds.
- The final state must still have active lane count `0` and one pending queue row.

## Rollback

Remove `env/tests/worktree-lane-claim-preflight.sh`, remove related assertions from `env/tests/test.sh`, and revert the queue/evidence handoff files for this slice.
