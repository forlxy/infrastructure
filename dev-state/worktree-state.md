# Worktree/Subagent State

This file is the main-branch recovery ledger for parallel `$dev-workflow` lanes. Read it before creating a Git worktree, spawning a lane subagent, resuming after interruption, merging a lane, or deleting lane state.

## Capacity

Maximum active lanes: 2

Active lane count: 1

Do not start a third active lane. A lane counts as active while its status is `claimed`, `worktree_created`, `subagent_running`, `ready_to_merge`, `merging`, `cleanup_pending`, or `blocked`.

## Current Git State

The repository has a valid `master` `HEAD`; `git rev-parse --verify HEAD` succeeds after baseline commit `a075121`. Git worktrees may be created only after the lane is claimed in this ledger and commit/worktree permission is explicit.

## Lane Lifecycle States

Allowed lifecycle statuses: `claimed`, `worktree_created`, `subagent_running`, `ready_to_merge`, `merging`, `cleanup_pending`, `blocked`, `archived`.

- `claimed`: the lane is reserved in this file before a worktree or subagent starts.
- `worktree_created`: the Git worktree path exists and is tied to the lane branch.
- `subagent_running`: a subagent or owner is actively working in the lane.
- `ready_to_merge`: lane verification is complete and the lane is waiting for main-branch integration.
- `merging`: main branch is integrating the lane branch.
- `cleanup_pending`: merge is complete and worktree/state cleanup remains.
- `blocked`: lane cannot progress without a recorded unblock condition.
- `archived`: lane is closed and retained only as historical evidence.

## Required Lane Fields

Every active lane row must record these fields:

Lane ID | Branch | Worktree path | Subagent or owner | Claimed PRD | Claimed slice | Owned files | Status | Started at | Last update | Merge target | Cleanup status
--- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ---
doccov-001-outdoc-neg-001 | lane/doccov-001-outdoc-neg-001 | F:/Develop/frastructure-doccov-001-outdoc-neg-001 | main | dev-state/prd-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.md | lane-claim-doccov-001-output-check-doc-coverage-negative-proof | env/tests/test-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.sh, env/tests/test.sh, dev-state slice docs | subagent_running | 2026-05-23 | 2026-05-23 | master | worktree_created

## Claim Rules

1. For subagent-only lane state, prefer `bash env/tests/worktree-lane-claim-helper.sh claim --lane-id ...` to claim a lane and `bash env/tests/worktree-lane-claim-helper.sh release --lane-id ...` to archive it after cleanup.
2. Before mutating the real ledger, verify the transaction against a temp-ledger copy with `FRASTRUCTURE_LANE_STATE_FILE=/tmp/.../worktree-state.md bash env/tests/worktree-lane-claim-helper.sh claim ...`, then run the matching `release` proof on that same temp ledger.
3. Do not point the helper at the real ledger until preflight and temp-ledger verification pass and the mutation is intentional.
4. Claim the lane in this file before creating a worktree or spawning a subagent.
5. Do not create Git worktrees until a valid `HEAD` exists and commit permission is explicit.
6. When `HEAD` is still unborn, subagent-only lane claims may use `_none_` for the worktree path, but live Git worktree creation remains blocked.
7. Use the helper for lane-state rows; it mutates only the lane state file and does not create commits, branches, or worktrees.
8. Record owned files narrowly enough to avoid conflicts with other lanes and the main worktree.
9. Use a branch name that includes the lane id and slice slug.
10. Set merge target to the current main branch, `master`, unless the repository branch policy changes.
11. Keep the lane count at two or fewer active lanes.

## Documentation Negative-Proof Output Checker

Use `bash env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the lane claim helper documentation negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only.

The checker verifies that `env/tests/test-worktree-lane-claim-helper-doc-negative-proof.sh` emits:

- `worktree_lane_claim_helper_doc_negative_exit_status=1`
- `worktree_lane_claim_helper_doc_negative_expected_failure_match=true`
- `worktree_lane_claim_helper_doc_negative_restored_match=true`
- `worktree_lane_claim_helper_doc_negative_post_restore_validation=pass`
- `test-worktree-lane-claim-helper-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-worktree-lane-claim-helper-doc-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Documentation Coverage Negative-Proof Output Checker

Use `bash env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the lane claim helper output-check documentation coverage negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only.

The checker verifies that `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh` emits:

- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
- `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Documentation Coverage Negative-Proof Output Checker Documentation Negative-Proof Output Checker

Use `bash env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the lane claim helper documentation coverage negative-proof output-check helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only.

The checker verifies that `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh` emits:

- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
- `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Documentation Coverage Negative-Proof Output Checker Documentation Negative-Proof Output Checker Documentation Coverage

Use `bash env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the lane claim helper documentation coverage negative-proof output-check documentation negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh` emits:

- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
- `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Latest Documentation Coverage Negative-Proof Output Checker

Use `bash env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the newest lane claim helper documentation coverage negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh` emits:

- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
- `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
- `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Latest Output Checker Documentation Coverage Negative-Proof Output Checker

Use `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the latest lane claim helper output-check documentation coverage negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof.sh` emits:

- `lane_claim_helper_latest_output_check_doc_coverage_negative_exit_status=1`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_expected_failure_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_restored_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_post_restore_validation=pass`
- `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Latest Short Output Checker Documentation Coverage Negative-Proof Output Checker

Use `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the latest short output-check documentation coverage negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` emits:

- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_expected_failure_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_restored_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_post_restore_validation=pass`
- `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Latest Short Output Checker Documentation Coverage Negative-Proof Output Checker Documentation Coverage

Use `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the latest short output-check documentation coverage negative-proof output-check helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` emits:

- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_expected_failure_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_restored_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_post_restore_validation=pass`
- `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Latest Short Output Checker Documentation Coverage Negative-Proof Output Checker Documentation Coverage Negative-Proof Output Checker

Use `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the latest short output-check documentation coverage negative-proof output-check documentation coverage helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` emits:

- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_expected_failure_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_restored_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_post_restore_validation=pass`
- `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Latest Short Output Checker Documentation Coverage Negative-Proof Output Checker Documentation Coverage Latest

Use `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the latest short output-check documentation coverage negative-proof output-check documentation coverage negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` emits:

- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_expected_failure_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_restored_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_post_restore_validation=pass`
- `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Latest Short Output Checker Documentation Coverage Latest Negative-Proof Output Checker

Use `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the latest short output-check documentation coverage latest negative-proof helper or its normal-suite assertions. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof.sh` emits:

- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_exit_status=1`
- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_expected_failure_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_restored_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_post_restore_validation=pass`
- `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Doc Coverage 001 Output Checker Documentation Coverage

Use `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the `doc-coverage-001` checker documentation or its normal-suite assertions. This section intentionally names the exact checker path instead of relying on "latest" ordering. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.sh` emits:

- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_output_check_doc_coverage_negative_exit_status=1`
- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_output_check_doc_coverage_negative_expected_failure_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_output_check_doc_coverage_negative_restored_match=true`
- `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_output_check_doc_coverage_negative_post_restore_validation=pass`
- `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Doc Coverage 001 Negative Proof Output Checker Documentation Coverage

Use `bash env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh` as an opt-in focused runtime check after changing the short `doc-coverage-001` negative-proof output checker or its normal-suite assertions. This section intentionally names the exact checker path instead of relying on "latest" ordering. It is not run by `env/tests/test.sh`; the normal suite reads this documentation as structure only, so run this checker serially from other `dev-state/worktree-state.md` readers.

The checker verifies that `env/tests/test-lane-claim-doccov-001-negative-proof.sh` emits:

- `lane_claim_doccov_001_negative_exit_status=1`
- `lane_claim_doccov_001_negative_expected_failure_match=true`
- `lane_claim_doccov_001_negative_restored_match=true`
- `lane_claim_doccov_001_negative_post_restore_validation=pass`
- `test-lane-claim-doccov-001-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`

The checker itself exits with `test-lane-claim-doccov-001-negative-proof-output-check: PASS output contract verified` when the output contract is intact.

## Recovery After Interruption

On resume, read this file first, then run `bash env/tests/worktree-lane-state-consistency.sh` or manually run `git worktree list --porcelain` and compare recorded worktree paths and branches with actual Git state. For each active lane, inspect the lane evidence, branch, owned files, and last update before continuing or reclaiming it. If a lane has no matching worktree or branch, mark it `blocked` with the missing state instead of silently reusing the lane id.

## Merge-Back And Cleanup

When a lane reaches `ready_to_merge`, verify the lane evidence, switch to the main worktree, merge completed work into `master`, and rerun the required main-branch checks. After a successful merge, remove the worktree with `git worktree remove`, delete or archive the lane state row, and update this file so the active lane count decreases. Do not delete a worktree or lane state before merge evidence is recorded.

## Current Active Lanes

No active worktree/subagent lanes are currently open.
