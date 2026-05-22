# Proposal: Latest Documentation Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof

Goal: add a repeatable negative-proof helper that temporarily corrupts the newest short-path output-check documentation field, proves the normal suite fails on the expected documentation assertion, and restores `dev-state/queue-validation.md`.

Class: standard

Path-length note:
- The repeated canonical filename chain previously reached Windows path-length limits for some `dev-state` artifacts.
- The canonical paths for this slice remain usable, but this slice keeps the shorter `latest-doc-negative-proof-*` naming pattern rather than returning to the older fully repeated helper-structure naming chain.

References:
- `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.md` as the single pending queue item.
2. This proposal describes the temporary documentation mutation and restore path.
3. The helper temporarily changes the exact `latest_doc_output_check_doc_negative_doc_doc_exit_status` bullet in `dev-state/queue-validation.md`.
4. The helper runs `bash env/tests/test.sh` under the temporary mutation and requires a non-zero exit status.
5. The helper requires the expected failure label: `Queue validation 文档说明 latest short output check doc negative proof doc negative proof exit status`.
6. The helper restores `dev-state/queue-validation.md` before it exits and proves byte-for-byte restoration with `cmp`.
7. Evidence records syntax checks, helper verification, restored normal-suite pass, path-length fallback, and queue state.
8. A new next-requirement PRD is written and queued as pending for the following iteration.

Non-goals:
- Do not leave `dev-state/queue-validation.md` mutated.
- Do not change existing helper or output-checker behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement the following output-check PRD in this iteration.

Implementation plan:
1. Add `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`.
2. In the helper, copy `dev-state/queue-validation.md` to a temp backup, mutate only the exact newest exit-status bullet, run the normal suite, capture the expected failure, restore the file, and emit stable summary fields.
3. Run the helper directly, then run the normal suite after restoration.
4. Write the next output-check PRD, evidence, queue update, and completion-audit update.

Verification:
- `bash -n env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` passes.
- `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` passes.
- `bash env/tests/test.sh` passes after helper restoration.
- Final broad checks include `bash -n env/tests/*.sh`, queue negative-proof helpers, hook JSON smoke, and exactly one pending row.
