# Proposal: Worktree Lane Protocol Integration

## Goal

Make the repository-local autonomous workflow instructions use `dev-state/worktree-state.md` as the control point for parallel worktree/subagent lanes.

## Class

standard

## Selected Slice

`worktree-lane-protocol`

## References

- `dev-state/prd-worktree-lane-protocol.md`
- `dev-state/worktree-state.md`
- `env/skills/workflow-orchestrator/SKILL.md`
- `env/commands/auto.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Scope

Update repo-local workflow instructions only:

- `env/skills/workflow-orchestrator/SKILL.md` must reference `dev-state/worktree-state.md`, require reading it before parallel lane opening or interrupted-lane recovery, enforce at most four active lanes, require claiming before spawning subagents or creating worktrees, require merge-back into `master` before worktree removal, and require deleting or archiving lane state after successful cleanup.
- `env/commands/auto.md` must expose the same lane protocol to the `/auto` route.
- `env/tests/test.sh` must add structural assertions that fail if those workflow instructions drift.
- `dev-state/work-queue.md`, `dev-state/completion-audit.md`, and this slice evidence must stay synchronized with the next-PRD handoff.

The external/global `E:/Develop/.codex/skills/dev-workflow/SKILL.md` is not edited in this slice. It already controls this run and has broader multi-agent guidance; the current PRD can be satisfied by the repository-local workflow documents that future Frastructure installs and `/auto` routes use.

## Non-goals

- Do not create live Git worktrees while `HEAD` is unborn.
- Do not spawn additional lane subagents for this docs/test slice.
- Do not change the work-queue schema.
- Do not require commits.

## Verification Plan

1. `C:\Program Files\Git\bin\bash.exe -n env/tests/test.sh`
2. `C:\Program Files\Git\bin\bash.exe env/tests/test.sh`
3. `C:\Program Files\Git\bin\bash.exe env/tests/queue-negative-proof.sh`
4. `git worktree list --porcelain`
5. `git rev-parse --verify HEAD` expected to fail while the repository has unborn `master`
6. `rg -n "\| pending \|" dev-state\work-queue.md`

## Review Plan

Use the existing verifier subagent if it returns before closeout. If it remains unavailable, complete a self-review against the PRD acceptance criteria and record the timeout as residual risk.
