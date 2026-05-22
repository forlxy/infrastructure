# Proposal: Latest Documentation Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check

Goal: add a focused output checker for the newest short-path documentation negative-proof helper so its summary fields and final PASS line are enforced deterministically without adding the mutation helper to the normal suite.

Class: standard

Path-length note:
- The repeated canonical filename chain previously reached Windows path-length limits for some `dev-state` artifacts.
- This slice continues the shorter `latest-doc-negative-proof-*` artifact naming pattern while preserving exact helper command references.

References:
- `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.md`
- `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`
- `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.md` as the single pending queue item.
2. This proposal describes the focused checker and path-length fallback.
3. The checker runs `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`.
4. The checker requires `latest_doc_output_check_doc_negative_exit_status=1`.
5. The checker requires `latest_doc_output_check_doc_negative_expected_failure_match=true`.
6. The checker requires `latest_doc_output_check_doc_negative_restored_match=true`.
7. The checker requires `test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof: PASS expected failure captured; queue-validation.md restored`.
8. The checker prints captured helper output and exits non-zero when any required line is missing.
9. The checker is not invoked from `env/tests/test.sh`.
10. Evidence records syntax checks, focused checker verification, restored normal-suite pass, path-length fallback, and queue state.
11. A new next-requirement PRD is written and queued as pending for the following iteration.

Non-goals:
- Do not change helper behavior unless the checker exposes a real helper contract issue.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement the following doc-coverage PRD in this iteration.

Implementation plan:
1. Add `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`.
2. Have it run the helper once, capture stdout/stderr, require each summary field and PASS line, and dump captured helper output on failure.
3. Verify syntax, focused checker runtime behavior, and restored normal suite.
4. Write the next doc-coverage PRD, evidence, queue update, and completion-audit update.

Verification:
- `bash -n env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes after helper restoration.
- Final broad checks include `bash -n env/tests/*.sh`, queue negative-proof helpers, hook JSON smoke, and exactly one pending row.
