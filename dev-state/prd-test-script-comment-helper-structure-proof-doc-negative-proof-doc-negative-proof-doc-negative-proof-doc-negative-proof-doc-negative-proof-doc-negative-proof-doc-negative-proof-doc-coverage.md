# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Coverage

## Goal

Document the latest documentation negative-proof helper and its focused output checker, then add normal-suite assertions that keep those docs in sync.

## Context

The repository now has `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` and a focused output checker for it. The helper proves the `doc_negative_doc_doc_doc_doc_doc_exit_status` documentation assertion fails under a temporary documentation mutation and restores `dev-state/queue-validation.md`. Its contract should be documented alongside the other validation helpers, and `env/tests/test.sh` should assert the key terms so future changes do not leave the workflow undocumented.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/queue-validation.md` documents `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`.
3. The same documentation mentions `doc_negative_doc_doc_doc_doc_doc_doc_exit_status`, `doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`, and `doc_negative_doc_doc_doc_doc_doc_doc_restored_match`.
4. The same documentation mentions `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`.
5. `env/tests/test.sh` asserts the documentation includes those helper/output-check terms.
6. Evidence records syntax checks, focused output checkers, and a final passing real-queue test.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage`: document the newest helper/output-check contract, add normal-suite doc assertions, verify, record evidence, and create the next PRD handoff.
