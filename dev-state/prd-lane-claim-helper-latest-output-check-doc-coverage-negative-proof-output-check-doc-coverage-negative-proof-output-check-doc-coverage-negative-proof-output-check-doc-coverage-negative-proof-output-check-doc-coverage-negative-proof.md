# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative proof that the normal suite fails when the newest focused output-check documentation in `dev-state/worktree-state.md` drifts.

## Context

The current documentation coverage slice adds normal-suite assertions for `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`. The next iteration should prove those assertions are meaningful by temporarily mutating one documented output field, capturing the expected failure, restoring the file, and rerunning validation.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add an opt-in restore-protected helper under `env/tests/` that temporarily mutates the newest documented `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1` field in `dev-state/worktree-state.md`.
3. The helper captures the expected `env/tests/test.sh` failure label for the newest documentation assertion.
4. The helper restores `dev-state/worktree-state.md` with a `cmp` proof and reruns `env/tests/test.sh` after restore.
5. The helper emits stable summary fields for exit status, expected failure match, restored match, and post-restore validation.
6. `env/tests/test.sh` asserts the helper source structure but does not run it.
7. Verification records normal suite PASS, focused helper PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof`: add the restore-protected documentation negative proof for the latest focused output checker documentation coverage.
