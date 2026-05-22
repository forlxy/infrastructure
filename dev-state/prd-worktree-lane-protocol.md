# PRD: Worktree Lane Protocol Integration

## Goal

Integrate the `dev-state/worktree-state.md` lane protocol into the repository's workflow instructions so future `$dev-workflow` iterations know when and how to claim, resume, merge, and clean up up to four worktree/subagent lanes.

## Context

The previous iteration adds a main-branch state artifact for parallel worktree/subagent lanes. The active objective also requires the workflow to actually use that state when parallel development is appropriate: main branch owns recovery state, completed lane work is merged back, worktrees are removed, and lane state is deleted or archived.

The repository still has an unborn `master`, so this PRD should continue avoiding live worktree creation unless a valid `HEAD` and explicit commit permission are present.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies which workflow documents or skills must reference `dev-state/worktree-state.md`.
3. Workflow instructions require reading `dev-state/worktree-state.md` before opening parallel lanes or resuming interrupted work.
4. Workflow instructions enforce at most four active worktree/subagent lanes.
5. Workflow instructions require claiming a lane before spawning a subagent or creating a worktree.
6. Workflow instructions require merge-back to the main branch before worktree removal.
7. Workflow instructions require deleting or archiving lane state after successful merge and worktree cleanup.
8. `env/tests/test.sh` adds structural assertions for the workflow instruction updates.
9. Verification records syntax, normal-suite PASS, queue negative proof PASS, current Git worktree status, and exactly one pending row for the following handoff.

## Non-goals

- Do not create live worktrees while `HEAD` is unborn.
- Do not spawn more than four subagent/worktree lanes.
- Do not change the work-queue table schema.
- Do not require commits unless commit permission is explicit.

## Suggested Slice

`worktree-lane-protocol`: update workflow instructions to use the state artifact, add structural assertions, verify, record evidence, and create the next PRD handoff.
