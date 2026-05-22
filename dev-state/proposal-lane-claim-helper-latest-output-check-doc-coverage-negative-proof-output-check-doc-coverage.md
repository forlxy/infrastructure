# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

Slice: `lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage`

## Goal

Document the latest short-path focused output checker in `dev-state/worktree-state.md` and add normal-suite assertions that keep its opt-in role, serial guidance, and output contract visible.

## References

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`
- Checker: `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh`
- Helper: `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof.sh`

## File List

- Modify `dev-state/worktree-state.md`.
- Modify `env/tests/test.sh`.
- Create this proposal.
- Create `dev-state/evidence-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`.
- Create next PRD `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.md`.
- Update `dev-state/work-queue.md` and `dev-state/completion-audit.md`.

## Non-goals

- Do not create commits, branches, live Git worktrees, or real lane claims while `HEAD` is unborn.
- Do not run the focused checker from the normal suite.
- Do not edit global skills.

## Implementation Plan

1. Add a `worktree-state.md` section for `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh`.
2. State that it is opt-in, not run by `env/tests/test.sh`, that normal suite reads the documentation as structure only, and that it should run serially from other `dev-state/worktree-state.md` readers.
3. List the helper summary lines, helper PASS line, and checker PASS line.
4. Add normal-suite assertions for the new documentation only.
5. Leave a new pending PRD for documentation negative-proof coverage of these new assertions.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh`
- `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- Drift and Git state checks recorded in evidence.

## Review Notes

Independent subagent review is skipped for this slice because the repository lane protocol requires a real lane claim before subagent work, while this PRD forbids live lane mutation and `HEAD` is unborn.
