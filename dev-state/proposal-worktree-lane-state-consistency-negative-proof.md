# Proposal: Worktree Lane State Consistency Negative Proof

## Selected Slice

- PRD: `dev-state/prd-worktree-lane-state-consistency-negative-proof.md`
- Slice: `worktree-lane-state-consistency-negative-proof`
- Class: standard
- Owner: main

## Scope

Add one opt-in negative-proof helper for the lane-state consistency checker. The helper must mutate only a temporary copy of `dev-state/worktree-state.md`, prove the real file still matches the backup with `cmp`, and rerun the normal suite after the proof.

## Plan

1. Add `env/tests/test-worktree-lane-state-consistency-negative-proof.sh`.
2. Add a test-only `FRASTRUCTURE_LANE_STATE_FILE` override to `env/tests/worktree-lane-state-consistency.sh`.
3. Copy `dev-state/worktree-state.md` into `mktemp` storage.
4. Change only the temporary copy from `Active lane count: 0` to `Active lane count: 1`, leaving the `_none_` placeholder row as zero active lanes.
5. Run `env/tests/worktree-lane-state-consistency.sh` against the temporary copy and require a nonzero exit with `active_lane_count_mismatch`.
6. Verify the real `dev-state/worktree-state.md` matches the backup with `cmp`, and rerun the consistency helper plus normal suite.
7. Add normal-suite structural assertions that the helper override and negative-proof helper have the expected output contract and no mutating Git commands.
8. Record evidence and queue one next PRD.

## Acceptance Mapping

Criterion | Implementation
--- | ---
Single pending source PRD | Start from `dev-state/prd-worktree-lane-state-consistency-negative-proof.md`
Smallest helper or mutation strategy | Add one helper override and one opt-in negative-proof helper
Mutates only lane state copy | Helper mutates `$TMP_DIR/worktree-state.md.broken`
Creates active count mismatch | Helper changes temporary copy from `Active lane count: 0` to `Active lane count: 1`
Captures expected failure | Helper requires `active_lane_count_mismatch`
Restores state | Helper uses `cmp -s "$BACKUP" "$REAL_LANE_STATE_FILE"`
No Git mutation | Helper contains no commit, branch, worktree add, or worktree remove command
Verification record | Evidence records focused proof, normal suite, queue proof, Git state, HEAD failure, and pending count

## Review Notes

Self-review focus:

- The proof must not mutate the canonical lane ledger during the negative check.
- The expected failure must be specific to the consistency helper, not a broad nonzero exit.
- The final repo state must leave `Active lane count: 0` and exactly one pending queue row.

## Rollback

Remove the `FRASTRUCTURE_LANE_STATE_FILE` override, remove `env/tests/test-worktree-lane-state-consistency-negative-proof.sh`, remove the related assertions from `env/tests/test.sh`, and revert the queue/evidence handoff files for this slice.
