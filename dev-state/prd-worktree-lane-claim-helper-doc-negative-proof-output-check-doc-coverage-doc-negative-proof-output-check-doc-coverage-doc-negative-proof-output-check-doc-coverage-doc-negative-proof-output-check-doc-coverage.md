# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

## Goal

Document `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` in `dev-state/worktree-state.md` and add normal-suite structural assertions so the focused checker contract stays visible without running the restore-protected checker in the normal suite.

## Context

The newest output checker validates the restore-protected documentation negative-proof helper by checking exact stable summary fields and the final helper PASS line. The next iteration should document how this checker is used, which fields it verifies, and why it remains opt-in and serial.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Update `dev-state/worktree-state.md` to document `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`.
3. The documentation names the checker as opt-in, states that it must run serially from normal-suite reads of `dev-state/worktree-state.md`, and states that `env/tests/test.sh` asserts its source without running it.
4. The documentation lists these checked helper output lines:
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
   - `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`
5. The documentation lists the checker PASS line `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified`.
6. `env/tests/test.sh` asserts the documentation contains the checker path, opt-in/serial guidance, every checked helper output line, and the checker PASS line.
7. Verification records normal suite PASS, focused output checker PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage`: document the newest focused output checker and add normal-suite assertions for that documentation.
