# Proposal: Latest DocDoc Coverage Negative Proof Output Check Documentation Coverage

## Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-coverage`

## Classification

Standard documentation/test-sync slice. The change updates repository workflow documentation and normal structural assertions only; it does not change helper runtime behavior.

## Acceptance Mapping

Requirement | Planned change | Verification
--- | --- | ---
Start from single pending PRD | Use `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md` as selected queue row | `rg -n "\\| pending \\" dev-state/work-queue.md`
Document helper/checker commands | Add a `queue-validation.md` section for both focused commands | `bash env/tests/test.sh`
Document stable output fields | List the three `latest_docdoc_doc_coverage_negative_*` fields as exact bullets | `bash env/tests/test.sh`
Normal suite asserts documentation | Add five structural assertions in `env/tests/test.sh` | `bash -n env/tests/test.sh`; `bash env/tests/test.sh`
Keep focused checks separate | Documentation states separation; normal suite only scans text | Self-review plus focused checker run directly
Write next PRD | Create the next negative-proof PRD and leave it as the only pending row | Queue validation and pending-row grep

## Owned Files

- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`
- `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof.md`
- This proposal and matching evidence file

## Review Notes

- Self-review should confirm `env/tests/test.sh` does not call `test-latest-docdoc-output-check-doc-coverage-negative-proof.sh` or its output checker.
- Exact bullet matching is required for `latest_docdoc_doc_coverage_negative_exit_status` because adjacent field names share long prefixes.

## Rollback

Revert this documentation section, the five assertions, and the queue/evidence handoff row if verification exposes drift.
