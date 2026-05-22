# Proposal: Worktree HEAD Readiness Negative Proof

## Goal

Add an opt-in mutation helper that proves the worktree HEAD readiness structural assertions fail when the helper stops reporting the required blocked-unborn-HEAD contract, then restores the helper.

## Class

standard

## Selected Slice

`worktree-head-readiness-negative-proof`

## References

- `dev-state/prd-worktree-head-readiness-negative-proof.md`
- `dev-state/evidence-worktree-head-readiness.md`
- `env/tests/worktree-head-readiness.sh`
- `env/tests/test.sh`
- `env/tests/queue-negative-proof.sh`
- `dev-state/worktree-state.md`

## Scope

- Add `env/tests/test-worktree-head-readiness-negative-proof.sh`.
- The helper backs up `env/tests/worktree-head-readiness.sh`, changes `blocked_unborn_head` to a broken placeholder, runs `env/tests/test.sh`, captures the expected readiness-helper assertion failure, restores the helper, verifies the restore with `cmp`, and reruns the normal suite after restore.
- Keep the helper opt-in; do not invoke it from `env/tests/test.sh`.
- Record verification, evidence, queue state, and the next pending PRD.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not change the queue schema.
- Do not edit global skills.
- Do not require or make commits.

## Review Plan

Use one subagent-only verifier review lane after implementation. Because the repository has unborn `master`, do not create a Git worktree for the reviewer. Claim the review lane in `dev-state/worktree-state.md` before spawning the reviewer and clean it back to active lane count `0` before final verification.

## Verification Plan

1. `C:\Program Files\Git\bin\bash.exe -n env/tests/test-worktree-head-readiness-negative-proof.sh`
2. `C:\Program Files\Git\bin\bash.exe env/tests/test-worktree-head-readiness-negative-proof.sh`
3. `rg -n "test-worktree-head-readiness-negative-proof" env\tests\test.sh` must return no matches.
4. `C:\Program Files\Git\bin\bash.exe -n env/tests/test.sh`
5. `C:\Program Files\Git\bin\bash.exe env/tests/test.sh`
6. `C:\Program Files\Git\bin\bash.exe env/tests/queue-negative-proof.sh`
7. `git worktree list --porcelain`
8. `git rev-parse --verify HEAD` expected to fail while `master` is unborn.
9. `rg -n "\| pending \|" dev-state\work-queue.md`

