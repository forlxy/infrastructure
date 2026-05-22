# Proposal: Worktree Lane Claim Preflight Negative Proof

## Selected Slice

- PRD: `dev-state/prd-worktree-lane-claim-preflight-negative-proof.md`
- Slice: `worktree-lane-claim-preflight-negative-proof`
- Class: standard
- Owner: main

## Scope

Add one opt-in negative-proof helper that mutates only a temporary copy of `dev-state/worktree-state.md` to simulate four active lanes, runs the claim preflight against that copy, and proves the preflight refuses another subagent-only lane with `capacity_full`.

## Plan

1. Add `env/tests/test-worktree-lane-claim-preflight-negative-proof.sh`.
2. Copy the real lane ledger into a temp directory and mutate only the temp copy.
3. Set the temp copy to `Active lane count: 4` with four `claimed` lane rows.
4. Run `env/tests/worktree-lane-claim-preflight.sh` with `FRASTRUCTURE_LANE_STATE_FILE` pointing at the temp copy.
5. Require `remaining_lane_capacity=0`, `subagent_only_lane_claim_ready=false`, and `subagent_only_lane_claim_blocker=capacity_full`.
6. Prove the real lane ledger still matches the backup with `cmp`.
7. Add normal-suite structural assertions for the helper contract and no mutating Git operations.
8. Record evidence and queue one next PRD.

## Acceptance Mapping

Criterion | Implementation
--- | ---
Single pending source PRD | Start from `dev-state/prd-worktree-lane-claim-preflight-negative-proof.md`
Smallest opt-in helper | Add one focused helper plus normal-suite structural assertions
Temporary-only mutation | Helper writes only `$TMP_DIR/worktree-state.md.broken`
Four active lanes | Helper sets `Active lane count: 4` and four `claimed` rows
Remaining capacity zero | Helper requires `remaining_lane_capacity=0`
Subagent blocker | Helper requires `subagent_only_lane_claim_ready=false` and `subagent_only_lane_claim_blocker=capacity_full`
Real ledger unchanged | Helper checks `cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"`
No Git or lane mutation | Helper contains no mutating Git commands and reports `lane_state_claim_created=false`
Verification record | Evidence records syntax, focused helper, normal suite, queue proof, Git state, HEAD failure, and pending count

## Review Notes

Self-review focus:

- The helper must not edit the real `dev-state/worktree-state.md`.
- The temp ledger must pass lane-state consistency before preflight readiness fields are trusted.
- The normal suite must keep this helper opt-in and structural only.
- Final queue state must still have exactly one pending next PRD.

## Rollback

Remove `env/tests/test-worktree-lane-claim-preflight-negative-proof.sh`, remove related assertions from `env/tests/test.sh`, and revert the queue/evidence handoff files for this slice.
