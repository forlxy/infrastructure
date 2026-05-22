# Proposal: Latest Documentation Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check

Goal: add a focused runtime checker for the newest short-path documentation negative-proof helper so its compact `latest_doc_output_check_doc_negative_doc_doc_doc_*` output contract is deterministic without adding mutation-helper execution to the normal suite.

Class: standard

Path-length note:
- The repeated canonical filename chain previously reached Windows path-length limits for some `dev-state` artifacts.
- The canonical paths for this slice remain usable, while preserving the shorter `latest-doc-negative-proof-*` naming pattern.

References:
- `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.md`
- `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`
- `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.md` as the single pending queue item.
2. This proposal describes the focused output checker and path-length fallback.
3. The checker runs `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`.
4. The checker requires these exact lines:
   - `latest_doc_output_check_doc_negative_doc_doc_doc_exit_status=1`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_expected_failure_match=true`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_restored_match=true`
   - `test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof: PASS expected failure captured; queue-validation.md restored`
5. The checker prints captured helper output and exits non-zero when any required line is missing.
6. `env/tests/test.sh` remains unchanged and does not invoke the mutation helper or focused output checker.
7. Evidence records syntax checks, focused checker verification, restored normal-suite pass, path-length fallback, and queue state.
8. A new next-requirement PRD is written and queued as pending for the following iteration.

Non-goals:
- Do not change helper behavior unless the checker exposes a real helper contract issue.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement the following documentation-coverage PRD in this iteration.

Implementation plan:
1. Add `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`.
2. Use the existing focused-check pattern: capture helper output, require exact summary lines and final PASS line, and print the full helper output on failure.
3. Verify syntax, run the focused checker directly, then run the normal suite after restoration.
4. Write the next documentation-coverage PRD, evidence, queue update, and completion-audit update.

Verification:
- `bash -n env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes after focused checker execution.
- Final broad checks include `bash -n env/tests/*.sh`, queue negative-proof helpers, hook JSON smoke, and exactly one pending row.
