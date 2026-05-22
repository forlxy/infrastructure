# Proposal: Worktree Subagent State Management

## Slice

`worktree-subagent-state-management`

## Classification

Standard workflow-hardening slice. It adds deterministic main-branch state tracking for future worktree/subagent lanes and validates the protocol structurally, without creating live Git worktrees while `HEAD` is unborn.

## Plan

1. Add `dev-state/worktree-state.md` as the main-branch recovery ledger for parallel lanes.
2. Document the lane capacity limit, current active count, exact allowed lifecycle states, required lane fields, claim rules, interruption recovery, merge-back, and cleanup behavior.
3. Add `env/tests/test.sh` structural assertions for the state artifact's path, capacity, lifecycle vocabulary, required fields, recovery guidance, cleanup guidance, and unborn-HEAD constraint.
4. Verify with `C:\Program Files\Git\bin\bash.exe -n env/tests/test.sh`, `C:\Program Files\Git\bin\bash.exe env/tests/test.sh`, `C:\Program Files\Git\bin\bash.exe env/tests/queue-negative-proof.sh`, `git worktree list --porcelain`, `git rev-parse --verify HEAD`, and a single-pending-row check.
5. Queue the next PRD for integrating the lane protocol into workflow/orchestration instructions.

## Owned Files

- `dev-state/worktree-state.md`
- `env/tests/test.sh`
- `dev-state/proposal-worktree-subagent-state-management.md`
- `dev-state/evidence-worktree-subagent-state-management.md`
- `dev-state/prd-worktree-lane-protocol.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from this PRD as single pending row | Current queue pending row is selected.
Proposal defines lane state file, lifecycle states, ownership fields, cleanup rules | This proposal names `dev-state/worktree-state.md`, the exact lifecycle vocabulary, and the documented protocol areas.
State artifact records at most four active lanes | `worktree-state.md` will state maximum active lanes and active lane count.
State artifact records required lane fields | `worktree-state.md` will include a required active-lane table schema.
State artifact documents interruption recovery | `worktree-state.md` will include a recovery section tied to `git worktree list --porcelain`.
State artifact documents merge-back and cleanup | `worktree-state.md` will include merge to `master`, `git worktree remove`, and delete/archive lane state guidance.
`env/tests/test.sh` asserts state artifact | Structural assertions will cover artifact path, capacity, lifecycle statuses, fields, recovery, cleanup, and unborn-HEAD guidance.
Verification records required commands | Evidence will include syntax, normal suite, queue negative proof, Git worktree status, and pending-row checks.
Unborn `HEAD` constraint recorded | Evidence and state artifact will record that live worktree creation was not attempted.

## Worktree Note

`git worktree list --porcelain` reports the main worktree with zero `HEAD`, and `git rev-parse --verify HEAD` fails. This slice therefore implements state management only; live worktree creation, merge-back, and cleanup execution remain future work after a valid commit exists and commit permission is explicit.
