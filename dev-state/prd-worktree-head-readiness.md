# PRD: Worktree HEAD Readiness Gate

## Goal

Add a deterministic readiness gate for live Git worktree lane execution so future `$dev-workflow` iterations can tell when the repository has a valid `HEAD`, when live worktrees are still blocked, and what evidence must be recorded before creating, merging, removing, or cleaning lane state.

## Context

The lane protocol, workflow integration, and negative proof are now in place. The remaining blocker for real worktree/subagent lanes is repository state: `master` is unborn and `git rev-parse --verify HEAD` fails. The workflow should keep making progress without pretending live worktree creation is available.

This PRD should create a repeatable local check or document-backed gate that reports the current readiness state and preserves the rule that live worktrees are not created until `HEAD` exists and commit permission is explicit.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal identifies the minimal repo-local readiness artifact or helper to add.
3. The readiness check records whether `git rev-parse --verify HEAD` succeeds.
4. The readiness check records current `git worktree list --porcelain` output.
5. The readiness check explicitly reports `blocked_unborn_head` while `HEAD` is invalid.
6. The readiness check does not create commits, branches, or worktrees.
7. The readiness check points operators back to `dev-state/worktree-state.md` for lane claim, merge, cleanup, and state deletion rules.
8. Verification records helper syntax PASS if a helper is added, normal suite PASS, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not change the queue schema.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-head-readiness`: add a small readiness helper or documentation artifact, verify the blocked-unborn-HEAD state, record evidence, and create the next PRD handoff.
