# Proposal: Latest DocDoc Coverage Negative Proof Output Check

## Selected Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check`

Class: `standard` verification hardening.

## Scope

Start from the single pending PRD: `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check.md`.

Owned files:
- `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check.sh`
- `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/evidence-latest-docdoc-output-check-doc-coverage-negative-proof-output-check.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

1. Confirm this PRD is the only pending queue row before edits.
2. Add this proposal before applying the checker.
3. Add a focused checker that runs `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof.sh`.
4. Require the three stable summary fields and final PASS line from the helper.
5. Verify with Bash syntax checks, focused checker PASS, normal-suite PASS, queue negative proof PASS, and a pending-row check.
6. Create one new next PRD and leave it pending for the following iteration.

## Review Notes

- The checker is intentionally separate from `env/tests/test.sh`; the normal suite remains structural and does not run mutation helpers.
- The checker follows the existing `require_line` output-contract style used by neighboring focused checkers.
- The next PRD documents this checker and adds normal-suite documentation assertions without running it from the normal suite.

## Rollback

Remove the new checker, proposal, evidence, and next PRD, then restore the previous pending queue row.
