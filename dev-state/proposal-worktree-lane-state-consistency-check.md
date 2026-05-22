# Proposal: Worktree Lane State Consistency Check

## Selected Slice

- PRD: `dev-state/prd-worktree-lane-state-consistency-check.md`
- Slice: `worktree-lane-state-consistency-check`
- Class: standard
- Owner: main

## Scope

Add the smallest repo-local read-only helper that can validate `dev-state/worktree-state.md` against its own active lane table and Git worktree porcelain output. Keep live Git worktree creation blocked while `HEAD` is unborn.

## Plan

1. Add `env/tests/worktree-lane-state-consistency.sh`.
2. Parse `Active lane count:` and the `## Required Lane Fields` table.
3. Count rows whose status is one of `claimed`, `worktree_created`, `subagent_running`, `ready_to_merge`, `merging`, `cleanup_pending`, or `blocked`.
4. Treat the `_none_` placeholder row as zero active lanes.
5. Run `git worktree list --porcelain` and `git rev-parse --verify HEAD`, emit stable summary fields, and fail on ledger/Git mismatches.
6. Add structural assertions in `env/tests/test.sh` for the helper contract and no mutating Git commands.
7. Link the helper from `dev-state/worktree-state.md`, record evidence, and queue exactly one next PRD.

## Acceptance Mapping

Criterion | Implementation
--- | ---
Single pending source PRD | Start from `dev-state/prd-worktree-lane-state-consistency-check.md`
Smallest helper or assertions | Add one read-only helper plus structural assertions
Declared count matches active rows | Helper compares `declared_active_lane_count` with `table_active_lane_count`
`_none_` is zero active lanes | Helper reports `placeholder_row_count` and skips `_none_` rows
Git porcelain recorded | Helper emits raw `git worktree list --porcelain` between begin/end markers
Unborn HEAD current state | Helper reports `head_status=blocked_unborn_head`, zero active lanes, and `git_worktree_main_only=true`
No mutation | Helper has no commit, branch, worktree add, or worktree remove command
Verification evidence | Evidence file records syntax, focused helper, normal suite, queue proof, Git state, HEAD failure, and pending count

## Review Notes

Self-review focus:

- The helper must be deterministic and read-only.
- The normal suite should assert helper structure without executing a mutation or expected-failure proof.
- The final repo state must leave `dev-state/worktree-state.md` at `Active lane count: 0`.

## Rollback

Remove `env/tests/worktree-lane-state-consistency.sh`, remove the related assertions from `env/tests/test.sh`, and remove the helper reference from `dev-state/worktree-state.md`.
