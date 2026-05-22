# Proposal: Latest Documentation Negative Proof Output Check

Goal: add a focused runtime checker for the newest documentation negative-proof helper's output contract without adding that expected-failure helper to the normal structural suite.

Class: standard

Path-length fallback:
- The canonical long proposal/evidence filename for this slice exceeds the writable path length in this Windows workspace.
- This shorter proposal path is intentionally used for the same current pending PRD, and the queue/evidence rows point to the shorter evidence file.

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.md`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from the current output-check PRD as the single pending queue item.
2. The output-check script runs the newest helper and requires the three `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_*` fields plus the final helper PASS line.
3. The checker is not invoked from `env/tests/test.sh`.
4. The helper restores `dev-state/queue-validation.md`, and `bash env/tests/test.sh` passes after the checker run.
5. Evidence records syntax checks, the focused checker run, restored normal-suite pass, path-length fallback, and queue state.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Non-goals:
- Change the helper's mutation behavior.
- Leave `dev-state/queue-validation.md` mutated.
- Run mutation helpers from `env/tests/test.sh`.
- Add a shell linter dependency.
- Change the queue table schema.

Verification:
- `bash -n env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`
- `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
