# Proposal: Lane Claim Doc Coverage 001 Negative Proof Output Check

## Goal

Add a short opt-in checker that verifies the stable output contract for `env/tests/test-lane-claim-doccov-001-negative-proof.sh`.

## References

- PRD: `dev-state/prd-lane-claim-doccov-001-negative-proof-output-check.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Helper: `env/tests/test-lane-claim-doccov-001-negative-proof.sh`
- New checker: `env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh`

## File List

- Create `env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-lane-claim-doccov-001-negative-proof-output-check.md`
- Create `dev-state/evidence-lane-claim-doccov-001-negative-proof-output-check.md`
- Create `dev-state/prd-lane-claim-doccov-001-output-check-doc-coverage.md`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`

## Non-goals

- Do not run the focused checker from `env/tests/test.sh`.
- Do not make the checker or normal suite create commits, branches, worktrees, worktree removals, or additional real lane claims.
- Do not edit global skills.

## Implementation Plan

1. Add `env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh` as an opt-in wrapper around the negative-proof helper.
2. Capture helper output once and verify the four stable summary fields.
3. Verify the helper final PASS line and emit a checker-specific PASS line.
4. Add source-only normal-suite assertions for the checker path, helper call, output capture, stable fields, PASS lines, and absence of Git/lane mutation commands.
5. Advance the queue to one pending documentation-coverage PRD for this checker.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh`
- `bash env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- `git diff --check`
