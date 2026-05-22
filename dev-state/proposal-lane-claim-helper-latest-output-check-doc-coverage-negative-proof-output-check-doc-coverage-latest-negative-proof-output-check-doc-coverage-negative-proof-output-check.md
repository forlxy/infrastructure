# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Goal

Add a focused opt-in output checker for the newest restore-protected documentation negative-proof helper.

## References

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Helper: `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.sh`

## File List

- Create `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- Create/update `dev-state/evidence-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- Create `dev-state/prd-lane-claim-latest-output-check-doc-coverage-001.md`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`

## Non-goals

- Do not run this focused checker from `env/tests/test.sh`.
- Do not create untracked or unrecorded real worktree lane claims.
- Do not edit global skills.

## Superseded PRD Detail

The target PRD was generated before the worktree baseline unblock and still carried an unborn-`HEAD` verification expectation. That expectation is formally superseded for this slice by `dev-state/prd-worktree-head-baseline-unblock.md` and the active worktree/subagent objective: verification must record that `HEAD` is ready, not an expected failure.

## Implementation Plan

1. Add a focused Bash checker that runs the newest restore-protected helper and captures its output.
2. Validate the helper's four stable summary fields with exact expected values.
3. Validate the helper's final PASS line and emit the checker final PASS line.
4. Add source-only normal-suite assertions for the checker.
5. Advance the queue to one short-path pending handoff PRD for checker documentation coverage.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`
- `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- `git status --short --branch`
