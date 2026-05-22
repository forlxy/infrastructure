# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Output Check

## Goal

Add a focused runtime output checker for `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`.

## Context

The latest helper proves the normal-suite documentation assertion fails when `doc_negative_doc_doc_doc_doc_doc_exit_status` documentation drifts and then restores `dev-state/queue-validation.md`. Existing helpers have paired output checkers that verify stable summary fields and final PASS lines without embedding the expected-failure run in the normal structural suite. This helper should have the same focused checker.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused checker runs `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`.
3. The checker asserts:
   - `doc_negative_doc_doc_doc_doc_doc_doc_exit_status=1`
   - `doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match=true`
   - `doc_negative_doc_doc_doc_doc_doc_doc_restored_match=true`
   - the helper final PASS line
4. The checker prints clear PASS/missing lines and dumps helper output on failure.
5. Evidence records syntax checks, the focused checker run, restored normal-suite pass, and queue state.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not run the mutation helper from `env/tests/test.sh`.
- Do not change helper behavior.
- Do not leave `dev-state/queue-validation.md` mutated.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check`: add the focused output checker, verify it, record evidence, and create the next PRD handoff.
