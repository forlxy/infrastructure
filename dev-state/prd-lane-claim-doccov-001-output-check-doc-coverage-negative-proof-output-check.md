# PRD: Lane Claim Doc Coverage 001 Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output-contract checker for `env/tests/test-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.sh`.

## Context

The previous iteration added a short restore-protected negative-proof helper for the `doc-coverage-001` negative-proof output-check documentation coverage assertions. The next iteration should add a small opt-in checker that runs that helper and verifies its stable summary fields plus final PASS line.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add a focused output checker with a short Windows-safe filename.
3. The checker runs `env/tests/test-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.sh`.
4. The checker verifies `lane_claim_doccov_001_output_check_doc_coverage_negative_exit_status=1`.
5. The checker verifies `lane_claim_doccov_001_output_check_doc_coverage_negative_expected_failure_match=true`.
6. The checker verifies `lane_claim_doccov_001_output_check_doc_coverage_negative_restored_match=true`.
7. The checker verifies `lane_claim_doccov_001_output_check_doc_coverage_negative_post_restore_validation=pass`.
8. The checker verifies the helper final PASS line and emits its own final PASS line.
9. `env/tests/test.sh` asserts the checker source structure but does not run the checker.
10. Verification records checker PASS, normal suite PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, and exactly one pending row for the following handoff.

## Non-goals

- Do not run the focused checker from `env/tests/test.sh`.
- Do not create or modify real worktree lane claims.
- Do not edit global skills.

## Suggested Slice

`lane-claim-doccov-001-output-check-doc-coverage-negative-proof-output-check`: add an opt-in output-contract checker for the short output-check documentation coverage negative-proof helper.
