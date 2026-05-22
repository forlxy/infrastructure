# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof Output Check

## Goal

Add an opt-in focused checker that verifies the runtime output contract for `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof.sh`.

## References

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Existing helper: `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof.sh`

## File List

- Create `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh`
- Modify `env/tests/test.sh`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`
- Create `dev-state/evidence-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.md`
- Create `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage.md`

## Non-goals

- Do not run this focused checker from the normal suite.
- Do not create commits, branches, real worktrees, or real lane claims while `HEAD` is unborn.
- Do not edit global skills.

## Implementation Plan

1. Add a focused Bash checker that runs the latest restore-protected helper and captures output.
2. Assert the helper summary fields:
   - `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_exit_status=1`
   - `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_expected_failure_match=true`
   - `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_restored_match=true`
   - `lane_claim_helper_latest_output_check_doc_coverage_latest_negative_post_restore_validation=pass`
3. Assert the helper PASS line and emit a checker PASS line.
4. Add source-only assertions in `env/tests/test.sh` proving the checker structure without executing it.
5. Advance the queue to a documentation coverage PRD for this checker.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh`
- `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state\work-queue.md`
- `git worktree list --porcelain`
- `git rev-parse --verify HEAD`
