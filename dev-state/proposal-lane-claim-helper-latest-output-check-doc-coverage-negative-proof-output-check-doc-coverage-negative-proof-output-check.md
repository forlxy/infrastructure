# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

Slice: `lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check`

## Goal

Add a focused output-contract checker for the latest short output-check documentation coverage negative-proof helper.

## References

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- Helper: `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh`

## File List

- Create `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`.
- Modify `env/tests/test.sh`.
- Create this proposal.
- Create `dev-state/evidence-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`.
- Create next PRD `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`.
- Update `dev-state/work-queue.md` and `dev-state/completion-audit.md`.

## Non-goals

- Do not create commits, branches, live Git worktrees, or real lane claims while `HEAD` is unborn.
- Do not run the focused checker from the normal suite.
- Do not edit global skills.

## Implementation Plan

1. Add a focused checker that runs the restore-protected helper and captures stdout/stderr.
2. Verify all stable helper summary fields and the helper PASS line.
3. Emit a final checker PASS line.
4. Add source-only normal-suite assertions for the checker path, helper invocation, output capture, expected helper lines, checker PASS line, and absence of Git/lane mutations.
5. Leave a new pending PRD for documenting this focused output checker.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh`
- `bash -n env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`
- `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`

## Review Notes

Independent subagent review is skipped for this slice because the repository lane protocol requires a real lane claim before subagent work, while this PRD forbids live lane mutation and `HEAD` is unborn.
