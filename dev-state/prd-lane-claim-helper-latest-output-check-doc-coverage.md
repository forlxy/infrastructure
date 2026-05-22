# PRD: Lane Claim Helper Latest Output Check Documentation Coverage

## Goal

Document the newest focused output checker, `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`, in `dev-state/worktree-state.md` and add normal-suite assertions so its opt-in role and output contract cannot silently drift.

## Context

The newest checker runs a restore-protected documentation negative-proof helper that temporarily mutates `dev-state/worktree-state.md`. It must remain opt-in and run serially from other `dev-state/worktree-state.md` readers, while the normal suite should validate only the checker documentation structure. This PRD uses a short filename because the fully expanded generated PRD filename exceeded the local Windows path limit.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/worktree-state.md` documents `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` as an opt-in focused runtime check.
3. The documentation says the checker is not run by `env/tests/test.sh`, that the normal suite reads the documentation as structure only, and that the checker should run serially from other `dev-state/worktree-state.md` readers.
4. The documentation lists these helper output lines:
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_expected_failure_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_restored_match=true`
   - `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_post_restore_validation=pass`
   - `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected documentation failure captured; dev-state/worktree-state.md restored`
5. The documentation lists the checker PASS line `test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified`.
6. `env/tests/test.sh` asserts the documentation path, opt-in wording, serial guidance, normal-suite separation, helper output lines, helper PASS line, and checker PASS line.
7. Verification records normal suite PASS, focused output checker PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage`: document the newest focused output checker and add normal-suite documentation assertions.
