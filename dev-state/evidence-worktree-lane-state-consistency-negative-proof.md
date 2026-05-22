# Evidence: Worktree Lane State Consistency Negative Proof

Slice: `worktree-lane-state-consistency-negative-proof`
Class: standard
Status: verified

## Changed Files

- `env/tests/test-worktree-lane-state-consistency-negative-proof.sh`
- `env/tests/worktree-lane-state-consistency.sh`
- `env/tests/test.sh`
- `dev-state/proposal-worktree-lane-state-consistency-negative-proof.md`
- `dev-state/prd-worktree-lane-claim-preflight.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`
- `dev-state/evidence-worktree-lane-state-consistency-negative-proof.md`

## Commands Run

- `bash -n env/tests/worktree-lane-state-consistency.sh`: PASS.
- `bash -n env/tests/test-worktree-lane-state-consistency-negative-proof.sh`: PASS.
- `bash -n env/tests/test.sh`: PASS.
- `bash env/tests/test-worktree-lane-state-consistency-negative-proof.sh`: PASS; temporary lane-state copy produced `active_lane_count_mismatch`, expected failure matched, and the real lane ledger matched the backup.
- `bash env/tests/test.sh`: PASS, 310 checks.
- `bash env/tests/worktree-lane-state-consistency.sh`: PASS; real ledger reports `declared_active_lane_count=0`, `table_active_lane_count=0`, `placeholder_row_count=1`, `git_worktree_count=1`, `git_worktree_main_only=true`, and `consistency_status=ok`.
- `bash env/tests/queue-negative-proof.sh`: PASS; expected copied-queue failure captured and real queue still has one pending row.
- `git worktree list --porcelain`: PASS; only the main worktree is listed.
- `git rev-parse --verify HEAD`: expected failure, `fatal: Needed a single revision`.
- `rg -n "\| pending \|" dev-state\work-queue.md`: PASS; exactly one pending row remains for `dev-state/prd-worktree-lane-claim-preflight.md`.

## Self-Review

- The consistency helper supports a test-only `FRASTRUCTURE_LANE_STATE_FILE` override.
- The negative proof copies `dev-state/worktree-state.md` to a temporary file before mutation.
- The mutation changes only the temporary copy from `Active lane count: 0` to `Active lane count: 1`.
- The proof requires the specific consistency-helper error `active_lane_count_mismatch`.
- The helper verifies the real ledger still matches the backup with `cmp` and reruns both the consistency helper and normal suite after the proof.
- The normal suite asserts the helper contract and the absence of mutating Git commands.

## Independent Review

- Verifier subagent: PASS.
- Blocking issues: none.
- Confirmed the proof mutates only the temporary lane-state copy, captures `active_lane_count_mismatch`, verifies the real ledger against the backup with `cmp`, and creates no commits, branches, or Git worktrees.
- Residual notes accepted: the single-pending start state is historical evidence after handoff advancement, and the repository still has unborn `master`.

## Traceability

Acceptance criterion | Evidence
--- | ---
Single pending source PRD | Queue started with only `dev-state/prd-worktree-lane-state-consistency-negative-proof.md` pending
Smallest helper strategy | `dev-state/proposal-worktree-lane-state-consistency-negative-proof.md`
Mutates only lane state copy | Helper mutates only `$TMP_DIR/worktree-state.md.broken`
Creates active count mismatch | Helper changes temporary declared active lane count from `0` to `1`
Captures expected failure | Helper requires `active_lane_count_mismatch`
Restores state | Helper emits `worktree_lane_state_consistency_negative_restored_match=true` after comparing the real ledger with the backup
No Git mutation | Helper source and normal-suite assertions
Verification record | This evidence file

## Verification Log

Focused negative-proof output:

```text
lane_state_file=/tmp/.../worktree-state.md.broken
declared_active_lane_count=1
table_active_lane_count=0
placeholder_row_count=1
consistency_status=failed
worktree-lane-state-consistency: error=active_lane_count_mismatch
worktree_lane_state_consistency_negative_source_declared_active_lane_count=0
worktree_lane_state_consistency_negative_broken_declared_active_lane_count=1
worktree_lane_state_consistency_negative_exit_status=1
worktree_lane_state_consistency_negative_expected_failure_match=true
worktree_lane_state_consistency_negative_restored_match=true
worktree_lane_state_consistency_negative_post_restore_validation=pass
```

Current real ledger check:

```text
declared_active_lane_count=0
table_active_lane_count=0
placeholder_row_count=1
git_worktree_count=1
git_worktree_main_only=true
head_status=blocked_unborn_head
consistency_status=ok
```

Current Git worktree porcelain:

```text
worktree F:/Develop/frastructure
HEAD 0000000000000000000000000000000000000000
branch refs/heads/master
```

## Residual Risks

- The repository still has unborn `master`; live Git worktree creation remains intentionally blocked.

## Follow-Up

Next PRD: `dev-state/prd-worktree-lane-claim-preflight.md`

## Commit/Worktree Status

No commit requested. No Git worktree was created. The repository still has unborn `master`, so live worktree creation remains blocked until a valid `HEAD` exists and commit permission is explicit.
