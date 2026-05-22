# Evidence: Worktree HEAD Readiness Negative Proof

## Slice

`worktree-head-readiness-negative-proof`

## Class

standard

## Status

verified

## Changed Files

- `env/tests/test-worktree-head-readiness-negative-proof.sh`
- `dev-state/proposal-worktree-head-readiness-negative-proof.md`
- `dev-state/evidence-worktree-head-readiness-negative-proof.md`
- `dev-state/prd-worktree-lane-state-consistency-check.md`
- `dev-state/worktree-state.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Commands Run

- `C:\Program Files\Git\bin\bash.exe -n env/tests/test-worktree-head-readiness-negative-proof.sh`: PASS.
- `C:\Program Files\Git\bin\bash.exe env/tests/test-worktree-head-readiness-negative-proof.sh`: PASS; temporarily changed `blocked_unborn_head` in `env/tests/worktree-head-readiness.sh`, `env/tests/test.sh` failed with the expected `Worktree HEAD readiness helper 报告 unborn HEAD 阻塞状态` assertion, the helper restored the file, `cmp` verified the restore, and the helper reran the normal suite after restore.
- `rg -n "test-worktree-head-readiness-negative-proof" env\tests\test.sh`: PASS by absence; the helper is opt-in and not invoked by the normal suite.
- `C:\Program Files\Git\bin\bash.exe -n env/tests/test.sh`: PASS.
- `C:\Program Files\Git\bin\bash.exe env/tests/test.sh`: PASS, 269 checks.
- `C:\Program Files\Git\bin\bash.exe env/tests/queue-negative-proof.sh`: PASS; captured the expected temporary zero-pending failure and confirmed the real queue still had one pending row.
- `git worktree list --porcelain`: PASS; only the main worktree is present, with unborn `master`.
- `git rev-parse --verify HEAD`: expected failure, `fatal: Needed a single revision`.
- `rg -n "\| pending \|" dev-state\work-queue.md`: PASS after handoff sync; exactly one pending row for `dev-state/prd-worktree-lane-state-consistency-check.md`.

## Review

A verifier subagent-only lane was claimed in `dev-state/worktree-state.md` before review. No Git worktree was created because `HEAD` is unborn. The verifier timed out and was shut down without findings, so this slice used self-review against the PRD acceptance criteria plus deterministic focused-helper output.

The review lane was cleaned from `dev-state/worktree-state.md`; active lane count is back to `0`.

Self-review checked that the helper:

- Mutates the intended `blocked_unborn_head` readiness contract.
- Requires an expected `[FAIL]` line from `env/tests/test.sh`.
- Restores `env/tests/worktree-head-readiness.sh` with `cmp` proof.
- Runs the normal suite after restore.
- Is not referenced from `env/tests/test.sh`.
- Does not create commits, branches, or worktrees.

## Traceability

Acceptance Criterion | Evidence
--- | ---
Start from this PRD as the single pending item | `dev-state/work-queue.md` had one pending row for `dev-state/prd-worktree-head-readiness-negative-proof.md` at slice start.
Proposal identifies smallest helper | `dev-state/proposal-worktree-head-readiness-negative-proof.md` scopes one opt-in mutation helper.
Mutates only a temporary copy or restores real helper | Helper backs up the real readiness helper and restores it on exit and before final checks.
Changes required readiness field | Helper replaces `blocked_unborn_head` with `blocked_head_missing_contract`.
Runs normal suite and captures expected failure | Focused helper output includes the expected readiness-helper `[FAIL]` and nonzero validator exit.
Verifies byte-for-byte restore | Helper prints `worktree_head_readiness_negative_restored_match=true` after `cmp`.
Remains opt-in | `rg -n "test-worktree-head-readiness-negative-proof" env\tests\test.sh` returned no matches.
Verification records required checks | Commands above record helper syntax/runtime, normal suite, queue negative proof, worktree status, expected `HEAD` failure, and final pending-row proof.

## Residual Risks

- The repository still has unborn `master`; live Git worktree creation, merge-back, worktree removal, and real lane-state deletion remain unavailable until a valid `HEAD` exists and commit permission is explicit.
- The verifier subagent timed out before returning findings; deterministic focused proof and self-review covered this narrow mutation-helper slice.
- Existing repository files remain broadly untracked because there is no initial commit; no commit was requested.

## Follow-ups

- Next PRD: `dev-state/prd-worktree-lane-state-consistency-check.md`.

## Commit/Worktree Status

No commit was made. No Git worktree was created. `dev-state/worktree-state.md` records active lane count `0`.

