# Worktree Cleanup Evidence Coverage

## Goal

Add a deterministic repository check that guards the cleanup evidence contract after a completed worktree lane is merged, removed, and archived from the active ledger.

## Acceptance Criteria

- A focused or normal-suite check verifies that cleanup evidence names the removed lane worktree path.
- The check verifies that cleanup evidence records deletion of `lane/smoke-lane-001-worktree-live-smoke-lane`.
- The check verifies that cleanup evidence records active lane count returning to `0`.
- The check verifies that `dev-state/worktree-state.md` still declares a maximum of 2 active lanes.
- `bash env/tests/test.sh` passes with the work queue still containing exactly one pending next PRD.

## Non-Goals

- Do not recreate or rerun the deleted smoke lane.
- Do not add another auxiliary worktree unless the lane ledger has been claimed first.
- Do not resume the older recursive documentation-negative-proof chain in this slice.

## Verification

- `bash env/tests/test.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
