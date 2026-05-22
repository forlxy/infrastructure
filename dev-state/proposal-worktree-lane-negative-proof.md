# Proposal: Worktree Lane Protocol Negative Proof

## Goal

Add an opt-in mutation helper that proves the new workflow lane protocol assertions fail when a required instruction drifts, then restores the mutated file.

## Class

standard

## Selected Slice

`worktree-lane-negative-proof`

## References

- `dev-state/prd-worktree-lane-negative-proof.md`
- `dev-state/worktree-state.md`
- `dev-state/evidence-worktree-lane-protocol.md`
- `env/tests/test.sh`
- `env/skills/workflow-orchestrator/SKILL.md`
- `env/commands/auto.md`
- `env/tests/queue-negative-proof.sh`

## Scope

- Add `env/tests/test-worktree-lane-protocol-negative-proof.sh`.
- The helper will back up `env/skills/workflow-orchestrator/SKILL.md`, mutate the required `Read \`dev-state/worktree-state.md\` before opening parallel lanes or resuming interrupted lane work` phrase, run `env/tests/test.sh`, confirm the expected workflow-orchestrator assertion failure, restore the file, verify restore with `cmp`, then run the normal suite after restore.
- Keep the helper opt-in; do not invoke it from `env/tests/test.sh`.
- Record verification, evidence, queue state, and the next pending PRD.

## Non-goals

- Do not create live Git worktrees while `HEAD` is unborn.
- Do not change the queue schema.
- Do not edit global skills.
- Do not require commits.

## Review Plan

Use one subagent-only review lane for the proposal/helper design. Because the repository has unborn `master`, do not create a Git worktree for that lane. The main worktree ledger is updated before spawning the reviewer and cleaned up before running tests.

## Verification Plan

1. `C:\Program Files\Git\bin\bash.exe -n env/tests/test-worktree-lane-protocol-negative-proof.sh`
2. `C:\Program Files\Git\bin\bash.exe env/tests/test-worktree-lane-protocol-negative-proof.sh`
3. `rg -n "test-worktree-lane-protocol-negative-proof" env\tests\test.sh` must return no matches.
4. `C:\Program Files\Git\bin\bash.exe -n env/tests/test.sh`
5. `C:\Program Files\Git\bin\bash.exe env/tests/test.sh`
6. `C:\Program Files\Git\bin\bash.exe env/tests/queue-negative-proof.sh`
7. `git worktree list --porcelain`
8. `git rev-parse --verify HEAD` expected to fail while `master` is unborn.
9. `rg -n "\| pending \|" dev-state\work-queue.md`
