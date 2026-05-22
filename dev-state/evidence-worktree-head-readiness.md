# Evidence: Worktree HEAD Readiness Gate

## Slice

`worktree-head-readiness`

## Class

standard

## Status

verified

## Changed Files

- `env/tests/worktree-head-readiness.sh`
- `env/tests/test.sh`
- `dev-state/proposal-worktree-head-readiness.md`
- `dev-state/evidence-worktree-head-readiness.md`
- `dev-state/prd-worktree-head-readiness-negative-proof.md`
- `dev-state/worktree-state.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Commands Run

- `C:\Program Files\Git\bin\bash.exe -n env/tests/worktree-head-readiness.sh`: PASS.
- `C:\Program Files\Git\bin\bash.exe env/tests/worktree-head-readiness.sh`: PASS; reported `head_status=blocked_unborn_head`, `head_verify_exit_status=128`, `head_verify_output=fatal: Needed a single revision`, `worktree_count=1`, `lane_state_file=dev-state/worktree-state.md`, `live_worktree_allowed=false`, and `mutation_policy=read_only_no_commits_branches_or_worktrees`.
- `C:\Program Files\Git\bin\bash.exe -n env/tests/test.sh`: PASS.
- Initial `C:\Program Files\Git\bin\bash.exe env/tests/test.sh` with a 120 second timeout: timed out before completion; treated as non-blocking timeout and rerun with a longer timeout.
- `C:\Program Files\Git\bin\bash.exe env/tests/test.sh`: PASS, 269 checks.
- `C:\Program Files\Git\bin\bash.exe env/tests/queue-negative-proof.sh`: PASS; captured the expected temporary zero-pending failure and confirmed the real queue still had one pending row.
- `git worktree list --porcelain`: PASS; only the main worktree is present, with unborn `master`.
- `git rev-parse --verify HEAD`: expected failure, `fatal: Needed a single revision`.
- `rg -n "\| pending \|" dev-state\work-queue.md`: PASS after handoff sync; exactly one pending row for `dev-state/prd-worktree-head-readiness-negative-proof.md`.

## Review

A verifier subagent reviewed the helper, proposal, test assertions, PRD, and lane ledger. It found the helper behavior matched the PRD and that no Git worktree had been created. Its only blocker was the temporary review-lane state: `env/tests/test.sh` expects `Active lane count: 0`, while the ledger was deliberately `1` during review. The review lane was then closed and `dev-state/worktree-state.md` was restored to active lane count `0` before final verification.

Self-review additionally checked that the readiness helper uses only read-only Git probes and that `env/tests/test.sh` rejects `git commit`, `git branch`, `git worktree add`, and `git worktree remove` inside the helper.

## Traceability

Acceptance Criterion | Evidence
--- | ---
Start from this PRD as the single pending item | `dev-state/work-queue.md` had one pending row for `dev-state/prd-worktree-head-readiness.md` at slice start.
Proposal identifies minimal repo-local helper | `dev-state/proposal-worktree-head-readiness.md` scopes one read-only Bash helper plus narrow structural assertions.
Readiness check records `git rev-parse --verify HEAD` | `env/tests/worktree-head-readiness.sh` runs the command and outputs `head_verify_exit_status` plus `head_verify_output`.
Readiness check records `git worktree list --porcelain` | Helper outputs `worktree_count` and the raw list between `worktree-list-begin` and `worktree-list-end`.
Reports `blocked_unborn_head` while `HEAD` is invalid | Runtime output recorded `head_status=blocked_unborn_head`.
Does not create commits, branches, or worktrees | Helper declares read-only mutation policy; `env/tests/test.sh` rejects mutating Git command patterns.
Points operators back to lane ledger | Helper outputs `lane_state_file=dev-state/worktree-state.md` and says to read it before lane claim, merge, cleanup, or state deletion.
Verification records required checks | Commands above record helper syntax/runtime, normal suite, queue negative proof, worktree status, expected `HEAD` failure, and final pending-row proof.

## Residual Risks

- The repository still has unborn `master`; live Git worktree creation, merge-back, worktree removal, and lane-state deletion for real lanes remain unavailable until a valid `HEAD` exists and commit permission is explicit.
- The readiness helper reports future `HEAD` success as `ready` but still sets live worktree allowance to `requires_explicit_commit_permission`; this preserves the current no-commit-without-permission policy.
- Existing repository files remain broadly untracked because there is no initial commit; no commit was requested.

## Follow-ups

- Next PRD: `dev-state/prd-worktree-head-readiness-negative-proof.md`.

## Commit/Worktree Status

No commit was made. No Git worktree was created. `dev-state/worktree-state.md` records active lane count `0`.

