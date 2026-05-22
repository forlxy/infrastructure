# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

## Goal

Document `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` and add normal-suite documentation assertions so future changes cannot silently drift its opt-in purpose, checked helper fields, final checker PASS line, or separation from `env/tests/test.sh`.

## Context

The newest focused output checker validates the output contract of the newest restore-protected documentation negative-proof helper. The next iteration should make that operator contract visible in `dev-state/worktree-state.md` and enforce the documentation with structural tests.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/worktree-state.md` documents when to run the focused output checker and that it remains opt-in.
3. The documentation lists the checked helper output lines:
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
   - `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`
4. The documentation lists the checker PASS line `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified`.
5. `env/tests/test.sh` asserts the documentation exists without running the opt-in checker.
6. Verification records normal suite PASS, focused output checker PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage`: document the newest focused output checker and add normal-suite documentation assertions.
