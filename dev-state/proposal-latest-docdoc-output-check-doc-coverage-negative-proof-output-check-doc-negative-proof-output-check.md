# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check

## Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check`

## Classification

Standard verification-hardening slice. It adds a focused runtime output checker for the latest documentation negative-proof helper and updates workflow evidence/queue state.

## Acceptance Mapping

Requirement | Planned change | Verification
--- | --- | ---
Start from single pending PRD | Use `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check.md` as selected queue row | `rg -n "\\| pending \\" dev-state/work-queue.md`
Proposal describes output contract | This file records the required helper output lines and separation from normal suite | Self-review
Focused checker verifies helper fields | Add `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check.sh` | Focused checker PASS
Normal suite remains separate | Do not edit `env/tests/test.sh` to call helper or checker | Self-review; normal suite PASS
Record verification and one pending row | Update evidence, queue, and audit after commands run | Normal suite, queue negative proof, pending grep
Write next PRD | Create doc-coverage PRD for this checker and leave it as pending | Queue checks

## Output Contract

The checker must require these exact lines from the helper:

- `latest_docdoc_output_check_doc_negative_exit_status=1`
- `latest_docdoc_output_check_doc_negative_expected_failure_match=true`
- `latest_docdoc_output_check_doc_negative_restored_match=true`
- `test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof: PASS expected failure captured; queue-validation.md restored`

## Owned Files

- `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check.sh`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`
- `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage.md`
- This proposal and matching evidence file

## Review Notes

- The checker is intentionally focused and should not be added to `env/tests/test.sh`.
- The checker prints helper output only on failure to keep PASS output compact and diagnosable.

## Rollback

Remove the checker, proposal/evidence files, and queue/audit handoff row if verification exposes drift.
