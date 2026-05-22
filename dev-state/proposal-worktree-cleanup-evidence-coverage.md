# Proposal: Worktree Cleanup Evidence Coverage

## Slice

`worktree-cleanup-evidence-coverage`

## Class

Standard. This is deterministic normal-suite coverage for already-recorded worktree cleanup evidence.

## Plan

1. Add focused `assert_contains` checks in `env/tests/test.sh` for `dev-state/evidence-worktree-live-smoke-lane.md`.
2. Verify the evidence records `git worktree remove F:/Develop/frastructure-smoke-lane-001`.
3. Verify the evidence records deletion and absence of `lane/smoke-lane-001-worktree-live-smoke-lane`.
4. Verify the evidence records `dev-state/worktree-state.md` active lane count returning to `0`.
5. Keep the normal-suite maximum-lane assertion anchored to `Maximum active lanes: 2`.
6. Keep the normal suite runnable from a fresh Git-for-Windows worktree by normalizing CRLF in shared assertions and command skill parsing.

## Owned Files

- `env/tests/test.sh`
- `env/tests/test-helpers.sh`
- `dev-state/proposal-worktree-cleanup-evidence-coverage.md`
- `dev-state/evidence-worktree-cleanup-evidence-coverage.md`

## Review

Worker-subagent implementation ran in `F:/Develop/frastructure-cleanup-coverage-001`, followed by main-agent takeover for final diff cleanup and verification. Review checks focus on scope, ASCII-only additions, and acceptance-criteria coverage.

## Rollback

Revert the lane commit to remove the added normal-suite cleanup evidence assertions and this slice documentation.
