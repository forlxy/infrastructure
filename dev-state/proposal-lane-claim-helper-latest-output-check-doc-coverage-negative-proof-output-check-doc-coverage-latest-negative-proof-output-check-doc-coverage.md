# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof Output Check Documentation Coverage

## Goal

Document the newest focused output checker in `dev-state/worktree-state.md` and add normal-suite assertions for that documentation.

## References

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Checker: `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh`

## File List

- Modify `dev-state/worktree-state.md`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage.md`
- Create `dev-state/evidence-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage.md`
- Create `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.md`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`

## Non-goals

- Do not run the focused checker from `env/tests/test.sh`.
- Do not create commits, branches, real worktrees, or real lane claims while `HEAD` is unborn.
- Do not edit global skills.

## Implementation Plan

1. Add a `dev-state/worktree-state.md` section for the new focused checker path.
2. Document that the checker is opt-in, must run serially from other `worktree-state.md` readers, and is not run by the normal suite.
3. Document the four stable summary fields, the helper PASS line, and the checker PASS line.
4. Add source-only normal-suite assertions for that documentation.
5. Advance the queue to a negative-proof PRD for this documentation coverage.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state\work-queue.md`
- `git worktree list --porcelain`
- `git rev-parse --verify HEAD`
