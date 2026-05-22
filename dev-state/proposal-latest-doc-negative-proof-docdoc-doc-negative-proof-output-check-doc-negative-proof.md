# Proposal: Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof

Goal: add a repeatable negative proof that the newest short-path output-check documentation assertion fails for the intended missing field when `dev-state/queue-validation.md` is temporarily corrupted, then restore the document byte-for-byte.

Class: standard

Path-length note:
- The canonical proposal/evidence filenames for the full chain remain at the Windows path-length edge.
- This slice uses the shorter `latest-doc-negative-proof-docdoc-*` proposal/evidence names while preserving exact helper names and assertion labels.

References:
- `dev-state/prd-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from the PRD above as the single pending queue item.
2. This proposal describes the temporary documentation mutation and restore path.
3. The helper temporarily replaces the exact Markdown bullet for `latest_doc_output_check_doc_negative_doc_doc_doc_doc_exit_status`.
4. `bash env/tests/test.sh` fails under the temporary mutation for `Queue validation 文档说明 latest short output check doc negative proof doc negative proof doc negative proof exit status`.
5. `dev-state/queue-validation.md` is restored before the helper exits.
6. Evidence records the expected failing command, restored normal-suite pass, path-length fallback, and queue state.
7. A new next-requirement PRD is written and queued as pending for the following iteration.

Non-goals:
- Do not leave `dev-state/queue-validation.md` mutated.
- Do not change helper or output-checker behavior outside the new helper.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.

Implementation plan:
1. Add `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof.sh`.
2. Have the helper backup `dev-state/queue-validation.md`, replace only the exact `latest_doc_output_check_doc_negative_doc_doc_doc_doc_exit_status` bullet, run `bash env/tests/test.sh`, capture the expected assertion label, restore from backup, and verify restore with `cmp`.
3. Emit stable summary fields with the next `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_*` prefix and a final PASS line.
4. Verify syntax, focused helper behavior, and the restored normal suite.
5. Record evidence, mark this queue row verified, and queue one next output-check PRD.

Verification:
- `bash -n env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof.sh` passes.
- `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof.sh` passes.
- `bash env/tests/test.sh` passes after the helper restores the documentation.
