# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output-contract checker for `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` so its stable summary fields and final PASS line cannot silently drift.

## Context

The newest helper is restore-protected but temporarily mutates `dev-state/worktree-state.md`. It should remain opt-in and serial, while a focused checker can validate its output contract when explicitly run.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused checker exists under `env/tests/` with a short Windows-safe path.
3. The checker runs `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` and captures stdout/stderr.
4. The checker verifies these helper output lines:
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1`
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_expected_failure_match=true`
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_restored_match=true`
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_post_restore_validation=pass`
   - `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`
5. The checker emits a final PASS line ending in `PASS output contract verified`.
6. `env/tests/test.sh` asserts the checker source structure but does not run it.
7. Verification records checker syntax PASS, helper syntax PASS, focused checker PASS, normal suite PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check`: add a focused opt-in output checker for the newest restore-protected documentation negative-proof helper.
