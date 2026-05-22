# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output-contract checker for `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, so its restore-protected negative-proof summary lines and final PASS line cannot silently drift.

## Context

The newest restore-protected documentation negative-proof helper mutates the newest focused output checker documentation field in `dev-state/worktree-state.md`, captures the expected normal-suite failure, restores the file, and reruns the normal suite. The next iteration should add an opt-in checker that validates the helper output contract without adding it to `env/tests/test.sh` runtime.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add an opt-in focused checker at `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`.
3. The checker runs `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, captures its output, and fails loudly with helper output markers if the helper exits non-zero or omits required contract lines.
4. The checker verifies these helper output lines:
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
   - `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`
5. The checker emits the PASS line `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified`.
6. `env/tests/test.sh` asserts the checker source exists and checks its output-contract assertions without running the opt-in checker.
7. Verification records normal suite PASS, focused output checker PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`: add the focused output checker for the newest restore-protected documentation negative-proof helper.
