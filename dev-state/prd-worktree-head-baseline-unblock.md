# Worktree Head Baseline Unblock

## Goal

Create a valid `master` `HEAD` and align the lane protocol with the current user limit of at most two active worktree/subagent lanes.

## Context

The active user goal requires `$dev-workflow` to continue with worktree plus subagent lanes, merge completed work back to the main branch, remove worktrees, and delete or archive lane state. Current Git state has no commits on `master`, so `git worktree add` cannot create real auxiliary worktrees.

## Acceptance Criteria

- `dev-state/worktree-state.md`, `/auto`, and `workflow-orchestrator` state a maximum of two active lanes.
- Capacity checks reject a third active lane and read the maximum from the ledger instead of hard-coding a stale value.
- `env/tests/test.sh`, `env/tests/test-worktree-lane-claim-preflight-negative-proof.sh`, and `env/tests/test-worktree-lane-claim-helper.sh` pass with the two-lane contract.
- A baseline commit exists on `master`, making `git rev-parse --verify HEAD` succeed.
- Initial commit risk is recorded: if a secret or local artifact was missed, cleanup requires a follow-up commit or history rewrite.

## Non-Goals

- Do not continue the old recursive documentation-negative-proof chain before real worktree execution is unblocked.
- Do not open more than two active worktree/subagent lanes.
- Do not remove historical evidence files during the baseline unblock.

## Verification

- `bash env/tests/worktree-lane-state-consistency.sh`
- `bash env/tests/test-worktree-lane-claim-preflight-negative-proof.sh`
- `bash env/tests/test-worktree-lane-claim-helper.sh`
- `bash env/tests/test.sh`
- `git rev-parse --verify HEAD`
- `git worktree list --porcelain`
