# Proposal: Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof

Goal: add a repeatable documentation negative-proof helper for the newest `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_exit_status` normal-suite assertion, preserving restore safety and stable machine-checkable output fields.

Class: standard

Path-length note:
- The canonical repeated filename chain has reached Windows path-length limits for some `dev-state` artifacts.
- This slice continues the shorter `latest-doc-negative-proof-docdoc-*` planning/evidence pattern while preserving exact helper names and output fields.

References:
- `dev-state/prd-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from the PRD above as the single pending queue item.
2. This proposal describes the documentation negative proof and restore behavior.
3. The helper temporarily corrupts the exact documented bullet `- \`latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_exit_status\``.
4. The helper runs `bash env/tests/test.sh` against the mutated documentation and requires the expected newest exit-status assertion label.
5. The helper restores `dev-state/queue-validation.md` and emits:
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_restored_match`
6. `env/tests/test.sh` remains the normal structural suite and does not invoke the mutation helper.
7. Evidence records syntax checks, helper PASS, restored normal-suite PASS, and queue state.
8. A new next-requirement PRD is written and queued as pending for the following iteration.

Non-goals:
- Do not change the documentation assertion contract unless the negative proof exposes a real mismatch.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement the following output-check PRD in this iteration.

Implementation plan:
1. Add `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`.
2. Use the existing mutation-helper pattern: back up `dev-state/queue-validation.md`, replace the exact bullet with a broken term, run `bash env/tests/test.sh`, require the expected assertion label, restore docs, and verify restoration with `cmp`.
3. Verify syntax, run the helper directly, then run the normal suite after restoration.
4. Write the next focused output-check PRD, evidence, queue update, and completion-audit update.

Verification:
- `bash -n env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` passes.
- `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` passes.
- `bash env/tests/test.sh` passes after helper execution.
