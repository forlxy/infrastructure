# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check

## Goal

Add a focused runtime output checker for `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`.

## Context

The previous iteration adds a focused documentation negative-proof helper that temporarily corrupts the newest `_doc_` exit-status documentation bullet, captures the expected `env/tests/test.sh` failure, restores `dev-state/queue-validation.md`, and reruns the normal suite. The repository pattern is to follow each mutation helper with a focused output checker that validates its stable summary fields and final PASS line while keeping both scripts outside the normal structural suite.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the focused output checker and confirms it remains outside `env/tests/test.sh` runtime invocation.
3. A focused checker runs the documentation negative-proof helper and requires:
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_exit_status=1`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_expected_failure_match=true`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_restored_match=true`
   - the helper final PASS line.
4. Verification records syntax checks, focused checker PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not change helper mutation semantics.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`: add the focused output checker, verify, record evidence, and create the next PRD handoff.
