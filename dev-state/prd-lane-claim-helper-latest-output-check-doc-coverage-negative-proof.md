# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative-proof helper proving the normal suite fails when `dev-state/worktree-state.md` stops documenting the latest focused output checker contract.

## Context

The latest focused output checker is now documented in `dev-state/worktree-state.md`, and `env/tests/test.sh` validates that documentation structurally. The next iteration should add an opt-in helper that temporarily mutates the newest documentation exit-status field, captures the expected normal-suite failure, restores the file, and reruns the normal suite after restore.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof.sh`.
3. The helper backs up `dev-state/worktree-state.md`, mutates `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`, runs `env/tests/test.sh`, captures the expected documentation assertion failure, restores `dev-state/worktree-state.md` through an EXIT trap, proves restore with `cmp`, and reruns `env/tests/test.sh` after restore.
4. The helper emits stable summary fields for negative exit status, expected failure match, restored match, and post-restore validation.
5. `env/tests/test.sh` asserts the helper source exists and checks the mutation/restoration contract without running the helper.
6. Verification records helper syntax PASS, normal suite PASS, focused negative proof PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof`: add the restore-protected documentation negative-proof helper for the latest focused output checker documentation.
