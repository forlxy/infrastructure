# PRD: Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof

## Goal

Prove the newest short-path output-check documentation assertions fail for the intended reason when the newly documented `latest_doc_output_check_doc_negative_doc_doc_doc_doc_*` term is temporarily corrupted, then restore the documentation.

## Context

The previous iteration documented `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check.sh` and the `latest_doc_output_check_doc_negative_doc_doc_doc_doc_*` summary fields in `dev-state/queue-validation.md`. The normal suite asserts these docs exist, but those documentation assertions should also have a repeatable negative proof.

The repeated canonical filename chain has reached the Windows path-length edge for `dev-state` artifacts, so this PRD continues the shorter `latest-doc-negative-proof-docdoc-*` naming pattern while preserving exact helper and checker command references in docs and tests.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the temporary documentation mutation and restore path.
3. The negative proof temporarily changes one newly documented required term, such as `latest_doc_output_check_doc_negative_doc_doc_doc_doc_exit_status`, in `dev-state/queue-validation.md`.
4. `bash env/tests/test.sh` fails under the temporary mutation for the expected documentation assertion.
5. `dev-state/queue-validation.md` is restored before the proof exits or before evidence is recorded.
6. Evidence records the expected failing command, the restored normal-suite pass, path-length fallback if relevant, and the queue state.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not leave `dev-state/queue-validation.md` mutated.
- Do not change helper or output-checker behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof`: add a repeatable negative proof for the newest short-path output-check documentation assertions, verify restoration, record evidence, and create the next PRD handoff.
