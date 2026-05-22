# Proposal: Latest DocDoc Output Check Documentation Coverage

## Selected Slice

`latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage`

Class: `standard` docs/test sync.

## Scope

Start from the single pending PRD: `dev-state/prd-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage.md`.

Owned files:
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- This proposal file
- `dev-state/evidence-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage.md`
- `dev-state/work-queue.md`
- A new shorter next PRD handoff file

## Acceptance Mapping

1. Confirm this PRD is the only pending queue row before edits.
2. Add this proposal before applying docs/test changes.
3. Document the newest helper command, output-check command, and three stable `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_*` fields in `dev-state/queue-validation.md`.
4. Add normal-suite structural assertions for those documented commands and fields in `env/tests/test.sh`.
5. Keep focused helper execution separate from `env/tests/test.sh`; the normal suite only reads documentation.
6. Verify with Bash syntax checks, the focused output checker, the normal suite, queue negative proof, and pending-row inspection.
7. Create one new next PRD and leave it pending for the following iteration.

## Review Notes

- The change is intentionally documentation and structural-test only; helper behavior is out of scope.
- Exact backticked bullet assertions are used for exit-status fields to avoid substring matches against prior generations.
- The next PRD uses a shorter filename because this chain is already near Windows path-length limits.

## Rollback

Revert this proposal, remove the new documentation block and new assertions, restore the previous pending queue row, and remove the new handoff PRD/evidence files.
