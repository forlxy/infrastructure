# PRD: Worktree Lane Protocol Negative Proof

## Goal

Add a repeatable negative proof that the workflow lane protocol assertions fail when required lane-protocol instructions are temporarily removed from `env/skills/workflow-orchestrator/SKILL.md` or `env/commands/auto.md`, then restore the files.

## Context

The previous iteration integrates `dev-state/worktree-state.md` into the repository-local workflow instructions and adds structural assertions to `env/tests/test.sh`. A focused mutation helper will make that protection auditable without relying on manual edits.

The repository still has unborn `master` and no valid `HEAD`, so this PRD should not create live Git worktrees.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused helper temporarily removes or mutates one required lane-protocol phrase from `env/skills/workflow-orchestrator/SKILL.md` or `env/commands/auto.md`.
3. The helper runs `env/tests/test.sh` against the temporary drift and captures the expected assertion failure.
4. The helper restores the mutated file and verifies the restored file matches the original content.
5. The helper is not invoked by the normal `env/tests/test.sh` suite.
6. Verification records syntax PASS for the helper and normal suite PASS after restore.
7. Verification records queue negative proof PASS and exactly one pending row for the following handoff.

## Non-goals

- Do not create live worktrees while `HEAD` is unborn.
- Do not change the queue schema.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-negative-proof`: add the focused mutation helper, verify restore behavior, run normal and queue checks, record evidence, and create the next PRD handoff.
