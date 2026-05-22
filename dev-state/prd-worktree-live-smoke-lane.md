# Worktree Live Smoke Lane

## Goal

Run one bounded development slice through a real auxiliary Git worktree and subagent lane, then merge it back to `master`, remove the worktree, and archive lane state.

## Acceptance Criteria

- The lane is claimed in `dev-state/worktree-state.md` before the worktree or subagent starts.
- The auxiliary worktree is created from a valid `master` `HEAD`.
- A subagent performs a bounded, disjoint-file implementation task inside the lane worktree.
- Main integrates the completed lane branch, reruns required checks, removes the worktree, and archives or deletes the lane state so active lane count returns to zero.
- `git worktree list --porcelain` and `dev-state/worktree-state.md` agree after cleanup.

## Verification

- `git rev-parse --verify HEAD`
- `git worktree list --porcelain`
- Lane-specific verification selected by the implementation task.
- `bash env/tests/worktree-lane-state-consistency.sh`
