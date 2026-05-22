# PRD: Worktree Subagent State Management

## Goal

Add main-branch state tracking for up to four parallel worktree/subagent development lanes so interrupted sessions can recover lane ownership, merge completed work back, and clean up worktrees plus state records.

## Context

The active objective now requires `$dev-workflow` iterations to support up to four parallel development lanes using a combination of Git worktrees and subagents. The main branch must maintain worktree state for interruption recovery. When a worktree lane completes, it should be merged back into the main branch, then the worktree and its state should be removed.

The current repository has no commit yet: `git worktree list --porcelain` reports unborn `master`, and `git rev-parse --verify HEAD` fails. This means new Git worktrees cannot be safely created from the current state in this iteration. The next slice should first add deterministic state tracking and validation around the intended protocol, without forcing a commit or merge operation.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal defines the worktree/subagent lane state file, lifecycle states, ownership fields, and cleanup rules.
3. A main-branch state artifact records lane capacity of at most four active lanes.
4. The state artifact records, for each active lane: lane id, branch, worktree path, subagent id or owner, claimed PRD/slice, owned files, status, started time, last heartbeat or update, merge target, and cleanup status.
5. The state artifact documents recovery behavior after interruption.
6. The state artifact documents merge-back and cleanup behavior: merge completed work to main, remove the worktree, and delete or archive the lane state.
7. `env/tests/test.sh` adds structural assertions for the state artifact's capacity, required fields, recovery guidance, and cleanup guidance.
8. Verification records syntax, normal-suite PASS, queue negative proof PASS, current Git worktree status, and exactly one pending row for the following handoff.
9. If Git worktree creation remains blocked by unborn `HEAD`, evidence records that as a constraint and does not claim live worktree execution.

## Non-goals

- Do not create or merge Git worktrees until the repository has a valid `HEAD` and commit permission is explicit.
- Do not spawn more than four development lanes.
- Do not remove unrelated untracked repository files.
- Do not change the work-queue table schema in this slice.

## Suggested Slice

`worktree-subagent-state-management`: add `dev-state/worktree-state.md`, structural validation in `env/tests/test.sh`, evidence for the current Git worktree constraint, and a next PRD handoff.
