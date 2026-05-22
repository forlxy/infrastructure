# Proposal: Worktree HEAD Readiness Gate

## Goal

Add a deterministic, repo-local readiness helper that reports whether live Git worktree lanes are currently possible and records the exact Git state that blocks them.

## Class

standard

## Selected Slice

`worktree-head-readiness`

## References

- `dev-state/prd-worktree-head-readiness.md`
- `dev-state/worktree-state.md`
- `env/tests/test.sh`
- `env/tests/queue-negative-proof.sh`

## Scope

- Add `env/tests/worktree-head-readiness.sh`.
- The helper runs only read-only Git commands:
  - `git rev-parse --verify HEAD`
  - `git worktree list --porcelain`
- The helper prints stable summary fields for `head_status`, `head_verify_exit_status`, `head_verify_output`, `worktree_list_exit_status`, `worktree_count`, `lane_state_file`, `lane_protocol`, `live_worktree_allowed`, and `mutation_policy`.
- While `HEAD` is invalid, the helper reports `head_status=blocked_unborn_head` and `live_worktree_allowed=false`.
- The helper points operators to `dev-state/worktree-state.md` before lane claim, merge, cleanup, or lane-state deletion.
- Add narrow structural assertions to `env/tests/test.sh` so the helper's read-only contract and output field names do not drift.
- Keep the helper independent from mutation helpers; it does not create commits, branches, or worktrees.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not change the queue schema.
- Do not edit global skills.
- Do not require or make commits.

## Review Plan

Use self-review against the PRD acceptance criteria because the slice is a narrow read-only helper and no live Git worktree lane is available while `HEAD` is unborn. The final review checks the helper for accidental mutating Git commands, verifies the normal suite assertions, and records the current Git constraint.

## Verification Plan

1. `C:\Program Files\Git\bin\bash.exe -n env/tests/worktree-head-readiness.sh`
2. `C:\Program Files\Git\bin\bash.exe env/tests/worktree-head-readiness.sh`
3. `C:\Program Files\Git\bin\bash.exe -n env/tests/test.sh`
4. `C:\Program Files\Git\bin\bash.exe env/tests/test.sh`
5. `C:\Program Files\Git\bin\bash.exe env/tests/queue-negative-proof.sh`
6. `git worktree list --porcelain`
7. `git rev-parse --verify HEAD` expected to fail while `master` is unborn.
8. `rg -n "\| pending \|" dev-state\work-queue.md`

