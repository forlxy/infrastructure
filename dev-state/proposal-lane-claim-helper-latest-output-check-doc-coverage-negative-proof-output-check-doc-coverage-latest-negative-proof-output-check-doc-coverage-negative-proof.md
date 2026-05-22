# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative proof that the normal suite fails when the newest focused output checker documentation coverage in `dev-state/worktree-state.md` drifts.

## References

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Documentation: `dev-state/worktree-state.md`

## File List

- Create `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.sh`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.md`
- Create `dev-state/evidence-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.md`
- Create `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`

## Non-goals

- Do not run this helper from the normal suite.
- Do not create commits, branches, real worktrees, or real lane claims while `HEAD` is unborn.
- Do not edit global skills.

## Implementation Plan

1. Add a focused Bash helper that backs up `dev-state/worktree-state.md`.
2. Mutate the newest documented output-check coverage `exit_status=1` field to a drifted variant.
3. Run `env/tests/test.sh`, capture the expected documentation assertion failure, and emit stable summary fields.
4. Restore `dev-state/worktree-state.md`, prove restoration with `cmp`, and rerun the normal suite after restore.
5. Add source-only normal-suite assertions for the helper.
6. Advance the queue to an output-check PRD for this helper.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.sh`
- `bash env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof-output-check-doc-coverage-negative-proof.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state\work-queue.md`
- `git worktree list --porcelain`
- `git rev-parse --verify HEAD`
