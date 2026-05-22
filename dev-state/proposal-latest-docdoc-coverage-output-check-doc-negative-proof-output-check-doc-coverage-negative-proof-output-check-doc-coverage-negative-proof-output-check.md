# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check`

## Classification

Standard verification-hardening slice. It adds one focused output-contract checker and workflow evidence, without changing helper mutation semantics, normal-suite behavior, or queue schema.

## Plan

1. Add a focused Bash checker that runs `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh`.
2. Assert the helper output includes its stable exit-status, expected-failure, restored-match fields, and final PASS line.
3. Keep the checker and helper outside `env/tests/test.sh`; the normal suite remains documentation/structure-only for this focused contract.
4. Record evidence, mark the current queue row verified, and queue exactly one next PRD for documenting this checker in `dev-state/queue-validation.md` and `env/tests/test.sh`.

## Owned Files

- `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`
- `dev-state/proposal-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- `dev-state/evidence-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- `dev-state/prd-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from single pending PRD | Use the current pending row as the selected slice.
Proposal and separation from normal suite | This document records the checker and no normal-suite invocation.
Focused checker asserts stable helper output | Checker requires the three stable summary fields and final PASS line.
Syntax checks pass | Run `bash -n` for the new checker and existing helper.
Normal suite does not invoke helper/checker | Run `rg` absence check against `env/tests/test.sh`.
Verification and handoff | Run focused checker, normal suite, queue negative proof, pending-row check, and sync evidence.
Write next PRD | Queue documentation-coverage PRD as the only pending row.

## Self-Review Notes

Review focus: expected output strings must exactly match the helper contract, failure output must include the helper output for diagnosis, and the checker must remain opt-in rather than invoked by `env/tests/test.sh`.
