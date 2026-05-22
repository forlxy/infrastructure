# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

Slice: `lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof`

## Goal

Add a restore-protected focused negative-proof helper for the latest short output-check documentation coverage assertions in `dev-state/worktree-state.md`.

## References

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.md`
- Documented checker: `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh`
- Documentation target: `dev-state/worktree-state.md`

## File List

- Create `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh`.
- Modify `env/tests/test.sh`.
- Create this proposal.
- Create `dev-state/evidence-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.md`.
- Create next PRD `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`.
- Update `dev-state/work-queue.md` and `dev-state/completion-audit.md`.

## Non-goals

- Do not create commits, branches, live Git worktrees, or real lane claims while `HEAD` is unborn.
- Do not run the focused mutation helper from the normal suite.
- Do not edit global skills.

## Implementation Plan

1. Add a focused helper that backs up `dev-state/worktree-state.md`, mutates the latest short output-check documentation exit-status field, captures the expected `env/tests/test.sh` failure, restores the file, and reruns the normal suite after restore.
2. Emit stable summary fields for negative exit status, expected failure match, restored match, and post-restore validation.
3. Add source-only normal-suite assertions for the helper path, EXIT trap, mutation target, failure label, summary fields, restoration check, and no Git/lane mutations.
4. Leave a new pending PRD for a focused output checker around this helper.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh`
- `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`

## Review Notes

Independent subagent review is skipped for this slice because the repository lane protocol requires a real lane claim before subagent work, while this PRD forbids live lane mutation and `HEAD` is unborn.
