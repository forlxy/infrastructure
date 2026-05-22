# Proposal: Worktree Lane Claim Helper

## Selected Slice

- PRD: `dev-state/prd-worktree-lane-claim-helper.md`
- Slice: `worktree-lane-claim-helper`
- Class: standard
- Owner: main

## Scope

Add one deterministic lane-state transaction helper plus one focused proof script. The helper may mutate the lane-state file it is pointed at, but this slice verifies it only through `FRASTRUCTURE_LANE_STATE_FILE` temporary copies. The real `dev-state/worktree-state.md` must remain unchanged.

## Helper Interface

`env/tests/worktree-lane-claim-helper.sh claim`:

- Requires `--lane-id`, `--owner`, `--prd`, `--slice`, and `--owned-files`.
- Accepts optional deterministic metadata: `--branch`, `--worktree-path`, `--started-at`, `--last-update`, `--merge-target`, and `--cleanup-status`.
- Refuses a claim at four active lanes with `claim_blocker=capacity_full`.
- Writes a complete `claimed` row and increments `Active lane count` when capacity remains.

`env/tests/worktree-lane-claim-helper.sh release`:

- Requires `--lane-id`.
- Archives the matching active row, updates `Last update` and `Cleanup status`, and decrements `Active lane count`.

## Plan

1. Add `env/tests/worktree-lane-claim-helper.sh`.
2. Add `env/tests/test-worktree-lane-claim-helper.sh`.
3. In the focused proof, copy `dev-state/worktree-state.md` to temp files and run claim/release only against the temp copy.
4. In the same proof, create a temp full-capacity ledger and require the helper to refuse another claim without changing that file.
5. Add normal-suite structural assertions for helper interface, override support, no Git mutation, and focused proof output fields.
6. Mark this queue row verified, create one next PRD for documentation coverage, and record evidence.

## Acceptance Mapping

Criterion | Implementation
--- | ---
Single pending source PRD | Start from `dev-state/prd-worktree-lane-claim-helper.md`
Proposal | This file
Lane-state override | Helper uses `FRASTRUCTURE_LANE_STATE_FILE`
Capacity refusal | Focused proof creates four active rows and expects `capacity_full`
Complete active row | Helper writes all required lane columns on claim
Active count consistency | Helper updates `Active lane count`; consistency helper verifies temp ledgers
Release/archive | Helper sets the claimed row to `archived` and restores active count
Real ledger unchanged | Focused proof compares the real ledger against a backup with `cmp`
Verification record | Evidence records syntax, focused proof, normal suite, queue proof, Git state, HEAD failure, and pending row

## Review Notes

Self-review focus:

- The helper must not call mutating Git commands.
- The focused proof must never point the helper at the real ledger for claim or release.
- Refused claims must leave the full-capacity temp file unchanged.
- The normal suite must assert structure only and keep focused mutation scripts opt-in.

Independent subagent review is skipped for this PRD because the lane protocol requires a real lane claim before spawning a subagent, while this PRD explicitly forbids claiming or reserving a real lane in `dev-state/worktree-state.md`.

## Rollback

Remove `env/tests/worktree-lane-claim-helper.sh`, `env/tests/test-worktree-lane-claim-helper.sh`, related assertions from `env/tests/test.sh`, and this slice's proposal/evidence/queue handoff files.
