# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Coverage

## Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage`

## Classification

Standard docs/test sync. The slice changes documentation and structural assertions only; it does not change helper or checker behavior.

## Plan

1. Document the latest focused documentation negative-proof helper and its output checker in `dev-state/queue-validation.md`.
2. Add normal-suite assertions in `env/tests/test.sh` for the helper command, checker command, and three stable output fields.
3. Keep the mutation helper and focused output checker separate from `env/tests/test.sh`; the normal suite only asserts that their contract is documented.
4. Record evidence, advance the current queue row to `verified`, and queue exactly one next PRD.

## Owned Files

- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`
- `dev-state/evidence-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage.md`
- `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from single pending PRD | Use the current pending queue row as the selected slice.
Write proposal | This document records scope, owned files, and verification.
Document commands and fields | Add a dedicated `queue-validation.md` section with both commands and all three output fields.
Normal-suite assertions | Add five `assert_contains` checks in `env/tests/test.sh`.
Do not invoke focused checks from normal suite | Only documentation text is inspected by `env/tests/test.sh`.
Verification and handoff | Run focused checker, normal suite, queue negative proof, and pending-row check after evidence/queue sync.
Write next PRD | Queue the next negative-proof PRD as the only pending row.

## Review Notes

Self-review focus: exact output-field bullet matching for the substring-prone exit-status field, no accidental helper invocation from `env/tests/test.sh`, and exactly one pending queue row after handoff.
