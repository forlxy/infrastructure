# PRD: Test Script Comment Helper Structure Proof Doc Coverage

## Goal

Document the new `test-script-comment-helper-structure-proof.sh` and output-check helper contract, then add normal-suite assertions that keep that documentation in sync.

## Context

The repository now has a repeatable helper-structure negative proof and a focused output checker. Existing queue negative-proof helpers are documented in `dev-state/queue-validation.md` and guarded by `env/tests/test.sh`; the new helper should have the same lightweight documentation coverage so future changes do not leave the workflow undocumented.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/queue-validation.md` or an appropriate dev-state validation note documents `test-script-comment-helper-structure-proof.sh`.
3. The same documentation mentions `definition_exit_status`, `usage_exit_status`, and `restored_match`.
4. The same documentation mentions `test-script-comment-helper-structure-proof-output-check.sh`.
5. `env/tests/test.sh` asserts the documentation includes those helper/output-check terms.
6. Evidence records syntax checks, the focused output checker, and a final passing real-queue test.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-coverage`: document the helper/output-check contract, add normal-suite doc assertions, verify, record evidence, and create the next PRD handoff.

