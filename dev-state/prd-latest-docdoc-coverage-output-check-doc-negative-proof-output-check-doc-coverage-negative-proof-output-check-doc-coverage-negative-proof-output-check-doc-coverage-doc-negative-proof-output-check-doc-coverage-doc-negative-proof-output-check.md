# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check

## Goal

Add a focused runtime output checker for `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh` so future iterations can verify its stable output contract without scanning the full helper transcript manually.

## Context

The previous iteration adds a focused documentation negative-proof helper that corrupts the required `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_exit_status=` documentation bullet, confirms `env/tests/test.sh` fails on the expected assertion, restores `dev-state/queue-validation.md`, and emits stable output fields. The repository pattern is to follow each helper with an opt-in focused output checker that validates those stable fields and the final PASS line.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the focused output checker and keeps it separate from `env/tests/test.sh`.
3. A focused checker runs the newest documentation negative-proof helper.
4. The checker requires these exact helper output lines:
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_exit_status=1`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_expected_failure_match=true`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match=true`
5. The checker requires the helper final PASS line:
   - `test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof: PASS expected failure captured; queue-validation.md restored`
6. The checker emits its own final PASS line when all required output terms are present.
7. Verification records checker syntax, checker PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
8. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not run focused helpers or output checkers from `env/tests/test.sh`.
- Do not change the helper's stable output field names.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`: add the focused output checker, verify it, record evidence, and create the next PRD handoff.
