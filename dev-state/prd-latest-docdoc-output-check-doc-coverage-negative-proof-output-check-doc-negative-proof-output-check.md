# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check

## Goal

Add a focused output-contract checker for `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof.sh`.

## Context

The previous iteration adds a repeatable documentation negative-proof helper for the latest DocDoc coverage output-check documentation assertions. The repository pattern follows each mutation helper with a focused output checker that verifies stable summary fields and the final PASS line without adding the expected-failure helper to `env/tests/test.sh`.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the output contract and confirms the checker remains separate from `env/tests/test.sh`.
3. A focused output checker verifies these helper output lines:
   - `latest_docdoc_output_check_doc_negative_exit_status=1`
   - `latest_docdoc_output_check_doc_negative_expected_failure_match=true`
   - `latest_docdoc_output_check_doc_negative_restored_match=true`
   - `test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof: PASS expected failure captured; queue-validation.md restored`
4. `env/tests/test.sh` does not invoke the mutation helper or focused output checker.
5. Verification records focused checker PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior beyond fixes needed to make its documented output contract true.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check`: add the focused output checker, verify it separately, record evidence, and create the next PRD handoff.
