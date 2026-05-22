# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Coverage

## Goal

Document the newest focused output checker and add normal-suite documentation assertions so the checker's command and output contract stay visible in `dev-state/queue-validation.md`.

## Context

The previous iteration added `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`. That checker runs the newest documentation assertion negative-proof helper and verifies the three `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_*` fields plus the helper PASS line.

The checker is intentionally separate from `env/tests/test.sh` because it executes an expected-failure mutation proof. The normal suite should only assert that the helper, checker, and output fields are documented.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/queue-validation.md` documents the newest helper command.
3. `dev-state/queue-validation.md` documents the newest output checker command.
4. The documentation mentions:
   - `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status`
   - `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match`
   - `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_restored_match`
5. `env/tests/test.sh` asserts that the helper, output checker, and summary fields are documented.
6. The exit-status documentation assertion uses exact Markdown bullet matching to avoid substring false positives.
7. The normal suite does not run mutation helpers or focused output checkers.
8. Evidence records syntax checks, focused checker verification, normal-suite pass, and queue state.
9. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper or output-checker behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage`: document the newest helper and output checker, add exact normal-suite documentation assertions, verify, record evidence, and create the next PRD handoff.
