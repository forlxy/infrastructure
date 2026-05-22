# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused output-contract checker for `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.sh`.

## Context

The previous iteration adds a repeatable mutation helper that proves the `latest_docdoc_output_check_doc_negative_doc_exit_status` documentation assertion fails when the exact bullet is temporarily changed, then restores `dev-state/queue-validation.md` and verifies the normal suite passes. The repository pattern is to add a focused output checker for each mutation helper so its emitted summary fields and PASS line stay stable.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the output-contract checker and confirms it remains separate from `env/tests/test.sh`.
3. A focused checker runs `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.sh` and asserts the output includes:
   - `latest_docdoc_output_check_doc_negative_doc_coverage_exit_status=`
   - `latest_docdoc_output_check_doc_negative_doc_coverage_expected_failure_match=true`
   - `latest_docdoc_output_check_doc_negative_doc_coverage_restored_match=true`
   - the final PASS line.
4. `bash -n` passes for the new checker and existing helper.
5. `env/tests/test.sh` does not invoke the mutation helper or focused output checker.
6. Verification records focused checker PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper mutation semantics.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check`: add the focused output checker, verify it, record evidence, and create the next PRD handoff.
