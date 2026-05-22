# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof

## Goal

Prove the latest documentation assertions fail for the intended reason when the queue-validation documentation for the latest helper loses a required output term, then restore the documentation.

## Context

The previous iteration documented `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` and added normal-suite assertions for the helper name, its focused output checker, and the `doc_negative_doc_doc_doc_doc_doc_doc_*` summary fields. Those assertions now need their own negative proof so future drift is caught by deterministic automation rather than manual review.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the temporary documentation mutation and restore path.
3. The negative proof temporarily changes one newly documented required term, such as `doc_negative_doc_doc_doc_doc_doc_doc_exit_status`, in `dev-state/queue-validation.md`.
4. `bash env/tests/test.sh` fails under the temporary mutation for the expected documentation assertion.
5. `dev-state/queue-validation.md` is restored before the proof exits or before evidence is recorded.
6. Evidence records the expected failing command, the restored normal-suite pass, and the queue state.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not leave `dev-state/queue-validation.md` mutated.
- Do not change helper behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof`: add a repeatable or documented negative proof for the newest doc assertions, verify restoration, record evidence, and create the next PRD handoff.
