# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output-contract checker for `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof.sh`.

## Context

The negative-proof helper temporarily mutates `dev-state/worktree-state.md`, so it must stay opt-in and run serially from other readers. A focused checker should verify its stable summary fields and final PASS line without adding it to the normal structure suite runtime.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh`.
3. The checker runs `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof.sh`, captures its output, and verifies:
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_exit_status=1`
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_expected_failure_match=true`
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_restored_match=true`
   - `lane_claim_helper_latest_output_check_doc_coverage_negative_post_restore_validation=pass`
   - `test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`
4. `env/tests/test.sh` asserts the checker source exists and checks the output contract without running the checker.
5. Verification records checker syntax PASS, normal suite PASS, focused output checker PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check`: add the focused output-contract checker for the latest documentation coverage negative-proof helper.
