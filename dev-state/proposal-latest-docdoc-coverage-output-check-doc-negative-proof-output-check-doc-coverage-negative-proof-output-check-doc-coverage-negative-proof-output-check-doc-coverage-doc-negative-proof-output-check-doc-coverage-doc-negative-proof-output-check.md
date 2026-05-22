# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check

## Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`

## Classification

Standard verification-hardening slice. It adds an opt-in focused output checker for the newest documentation negative-proof helper and leaves the normal structural suite unchanged.

## Plan

1. Create a focused output checker under `env/tests/` for this PRD's long slice name.
2. Run `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`.
3. Require the exact stable helper fields:
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_exit_status=1`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_expected_failure_match=true`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match=true`
4. Require the helper final PASS line.
5. Emit a checker-specific final PASS line when the helper output contract is intact.
6. Verify checker syntax, checker runtime, normal suite, queue negative proof, and pending-row handoff.
7. Mark this queue row verified and create the next documentation-coverage PRD without implementing it in this iteration.

## Owned Files

- `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`
- `dev-state/proposal-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.md`
- `dev-state/evidence-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.md`
- `dev-state/prd-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from this PRD as the single pending queue item | Selected the current pending row as this iteration's slice.
Proposal describes focused output checker and normal-suite boundary | This proposal names the checker and confirms it remains opt-in.
Checker runs newest helper | Planned checker invokes the exact helper path.
Checker requires exact stable fields | Planned fixed-string `require_line` checks match the PRD fields.
Checker requires helper final PASS line | Planned fixed-string `require_line` checks the helper PASS line.
Checker emits own final PASS line | Planned final echo reports output contract verified.
Verification records required commands | Evidence will record syntax, checker, normal suite, queue proof, and handoff checks.
Next PRD queued | Queue update will add exactly one following pending row.

## Self-Review Notes

Review focus: the checker must not mutate files directly, must surface the helper transcript on failure, and must not be invoked by `env/tests/test.sh`.
