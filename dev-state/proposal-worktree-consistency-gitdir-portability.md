# Proposal: Worktree Consistency Gitdir Portability

## Slice

`worktree-consistency-gitdir-portability`

## Class

Standard. The change is limited to a read-only consistency helper and an opt-in focused proof for an already claimed auxiliary worktree lane.

## Problem

When the helper runs from a Git-for-Windows auxiliary worktree under WSL Bash, normal `git` discovery can fail because `.git` contains a Windows-style `gitdir:` path such as `F:/Develop/...`. Git under WSL treats that as relative to the current directory and cannot resolve the worktree gitdir.

## Plan

1. Keep the normal Git discovery path for main worktrees and environments where `git rev-parse --show-toplevel` already works.
2. Add a fallback that reads `.git`, detects a Windows absolute `gitdir:` path, converts it through `wslpath` when available, and runs Git with explicit `--git-dir` and `--work-tree` arguments.
3. Normalize CRLF at lane-state parser boundaries so fresh Git-for-Windows worktree checkouts do not make numeric state fields fail Bash integer checks.
4. Add an opt-in focused proof script that verifies the live auxiliary worktree path, active lane counts, explicit fallback source, and PASS line without creating or deleting real worktrees.
5. Record evidence for both the main helper and focused proof.

## Owned Files

- `env/tests/worktree-lane-state-consistency.sh`
- `env/tests/test-worktree-lane-state-consistency-gitdir-portability.sh`
- `dev-state/proposal-worktree-consistency-gitdir-portability.md`
- `dev-state/evidence-worktree-consistency-gitdir-portability.md`

## Review

Review scope is limited to preserving existing output keys, ensuring the fallback is read-only, confirming no real worktree lifecycle mutation is introduced, and matching PRD acceptance criteria.

## Rollback

Revert the lane commit to restore the previous consistency helper and remove the opt-in portability proof and slice docs.
