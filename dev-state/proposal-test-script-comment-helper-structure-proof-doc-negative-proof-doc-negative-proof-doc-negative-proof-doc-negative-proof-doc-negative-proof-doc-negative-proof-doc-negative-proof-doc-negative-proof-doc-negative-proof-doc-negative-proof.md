# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof

Goal: add a repeatable negative-proof helper for the newest queue-validation documentation assertions, proving the normal suite fails when the required newest exit-status bullet is temporarily corrupted and the documentation is restored afterward.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.md` as the single pending queue item.
2. The helper mutates only the exact documented bullet `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status` in `dev-state/queue-validation.md`.
3. `bash env/tests/test.sh` fails under the temporary mutation for the expected newest `comment helper proof doc negative proof ... exit status` documentation assertion.
4. `dev-state/queue-validation.md` is restored byte-for-byte before the helper exits.
5. Evidence records the helper syntax check, expected failing command, restored normal-suite pass, and queue state.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Leave `dev-state/queue-validation.md` mutated.
- Change helper or output-checker behavior outside the new proof script.
- Run mutation helpers from `env/tests/test.sh`.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's output-check PRD in this iteration.

Implementation plan:
1. Create the new negative-proof helper by mirroring the latest helper pattern and advancing the mutation target and output field names one level.
2. Mutate the exact `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status` bullet to the wrong `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_status` bullet in a temporary real-file state.
3. Run `bash env/tests/test.sh`, require a non-zero status, and require the expected newest documentation assertion label in the captured output.
4. Restore `dev-state/queue-validation.md` from a backup via trap and verify with `cmp`.
5. Run focused syntax/helper checks and the broad normal suite.
6. Record evidence, mark this queue row verified, and queue the next output-check PRD.

Verification:
- `bash -n env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` passes and emits the expected failure summary plus restore confirmation.
- `bash env/tests/test.sh` passes with the restored real documentation.
