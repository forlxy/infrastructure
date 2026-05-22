# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Output Check

## Goal

Add a focused runtime output checker for the newest documentation assertion negative-proof helper so its summary fields and final PASS line are independently guarded.

## Context

The previous iteration added `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`. That helper temporarily corrupts the latest documented exit-status bullet, proves `env/tests/test.sh` fails for the expected assertion, and restores `dev-state/queue-validation.md`.

The helper now needs the same focused output-contract check used by earlier helpers. The checker must remain separate from `env/tests/test.sh` because it runs an expected-failure mutation proof.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the focused output checker and its non-mutating expectations around restored repository state.
3. A new output-check script runs the helper and requires:
   - `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_exit_status=1`
   - `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match=true`
   - `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match=true`
   - the helper final PASS line
4. The checker is not invoked from `env/tests/test.sh`.
5. `bash env/tests/test.sh` passes after the checker run.
6. Evidence records syntax checks, the helper run or checker run, restored normal-suite pass, and queue state.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change the helper's mutation behavior.
- Do not leave `dev-state/queue-validation.md` mutated.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check`: add the focused output checker for the newest helper, verify restoration and normal-suite health, record evidence, and create the next PRD handoff.
