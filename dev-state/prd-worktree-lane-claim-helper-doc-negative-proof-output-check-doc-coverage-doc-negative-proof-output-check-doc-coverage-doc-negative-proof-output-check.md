# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output checker for `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh` so future changes cannot silently remove its required summary fields, expected-failure proof, restore proof, post-restore validation, or final PASS line.

## Context

The newest documentation negative-proof helper captures a normal-suite failure and restores `dev-state/worktree-state.md`. A follow-up runtime output checker should verify that helper remains queryable without requiring humans to inspect the full normal-suite output.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused output-check helper runs the newest documentation negative-proof helper.
3. The checker asserts output includes:
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
   - `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`
4. The checker remains opt-in and does not run from the normal suite.
5. The checker and proof helper do not create commits, branches, live Git worktrees, or real lane claims.
6. Verification records syntax PASS, focused output checker PASS, normal suite PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`: add a focused runtime output checker for the newest documentation negative-proof helper.
