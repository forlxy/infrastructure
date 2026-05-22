# Proposal: Worktree Head Baseline Unblock

## Slice

`worktree-head-baseline-unblock`

## Class

Standard. The change updates workflow rules and creates the repository baseline commit needed for real worktree lanes.

## Plan

1. Change lane capacity documentation and tests from four lanes to two lanes.
2. Make `worktree-lane-state-consistency.sh` read `Maximum active lanes` from `dev-state/worktree-state.md`.
3. Verify the focused lane-capacity helpers and normal structural suite.
4. Commit the current tree as the initial `master` baseline after secret/artifact checks.
5. Use the valid `HEAD` to continue into a real worktree/subagent smoke lane.

## Owned Files

- `dev-state/worktree-state.md`
- `dev-state/work-queue.md`
- `dev-state/prd-worktree-head-baseline-unblock.md`
- `dev-state/proposal-worktree-head-baseline-unblock.md`
- `dev-state/evidence-worktree-head-baseline-unblock.md`
- `env/skills/workflow-orchestrator/SKILL.md`
- `env/commands/auto.md`
- `env/tests/worktree-lane-state-consistency.sh`
- `env/tests/test-worktree-lane-claim-preflight-negative-proof.sh`
- `env/tests/test-worktree-lane-claim-helper.sh`
- `env/tests/test.sh`

## Review

Subagent review confirmed a baseline commit is the minimal safe unblocker for live worktrees. It found no obvious files to exclude after `.gitignore`, ignored-status, and secret-pattern checks, with the residual risk that missed local artifacts would require cleanup by later commit or history rewrite.

## Rollback

Before the baseline commit, revert the touched docs/tests. After the baseline commit, use a follow-up commit to correct tracked artifacts; avoid history rewrite unless a secret is discovered.
