# PRD: Latest DocDoc Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output-contract checker for `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof.sh`.

## Context

The previous iteration added a repeatable helper that temporarily corrupts the `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status` documentation bullet, verifies the intended `env/tests/test.sh` assertion failure, and restores `dev-state/queue-validation.md`.

The next iteration should verify that helper's public output remains stable without adding the mutation helper to the normal structural suite.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the output-contract checker and confirms focused checks remain separate from `env/tests/test.sh`.
3. A focused checker runs `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof.sh`.
4. The checker requires these helper output lines:
   - `latest_docdoc_doc_coverage_negative_exit_status=1`
   - `latest_docdoc_doc_coverage_negative_expected_failure_match=true`
   - `latest_docdoc_doc_coverage_negative_restored_match=true`
   - the helper final PASS line
5. Verification records checker PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior unless the output contract is wrong.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check`: add the focused checker for the latest DocDoc coverage negative-proof helper, verify it, record evidence, and create the next PRD handoff.
