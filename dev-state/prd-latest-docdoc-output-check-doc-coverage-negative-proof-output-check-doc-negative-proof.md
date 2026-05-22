# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof

## Goal

Add a repeatable negative-proof helper that proves the normal-suite documentation assertions for the latest DocDoc coverage output checker fail when a required documented output field is removed or corrupted.

## Context

The previous iteration documented `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check.sh` and added normal-suite assertions for its documented commands and stable output fields. The persistent workflow pattern adds a follow-up negative-proof helper so those documentation assertions are proven to fail for intentional drift and restore repository docs afterward.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the mutation target, restore behavior, and focused verification path.
3. A focused helper temporarily mutates `dev-state/queue-validation.md` so the `latest_docdoc_doc_coverage_negative_exit_status` documentation assertion fails for the expected reason.
4. The helper restores `dev-state/queue-validation.md` before exit and reports stable summary fields for exit status, expected-failure match, and restore match.
5. `env/tests/test.sh` is not changed to run the helper.
6. Verification records helper PASS, normal-suite PASS after restore, queue negative proof PASS, and exactly one pending row for the following handoff.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change existing helper or output-checker behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof`: add the negative-proof helper, verify restoration and expected failure matching, record evidence, and create the next PRD handoff.
