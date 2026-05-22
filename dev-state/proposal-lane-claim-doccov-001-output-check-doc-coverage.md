# Proposal: Lane Claim Doc Coverage 001 Output Check Documentation Coverage

## Goal

Document the short `doc-coverage-001` negative-proof output checker in `dev-state/worktree-state.md` and add normal-suite source assertions for that documentation.

## References

- PRD: `dev-state/prd-lane-claim-doccov-001-output-check-doc-coverage.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Checker: `env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh`

## File List

- Modify `dev-state/worktree-state.md`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-lane-claim-doccov-001-output-check-doc-coverage.md`
- Create `dev-state/evidence-lane-claim-doccov-001-output-check-doc-coverage.md`
- Create `dev-state/prd-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.md`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`

## Non-goals

- Do not run the focused checker from `env/tests/test.sh`.
- Do not make the focused checker or `env/tests/test.sh` create commits, branches, worktrees, or additional real lane claims.
- Do not edit the main worktree or global skills.

## Implementation Plan

1. Add a `dev-state/worktree-state.md` section for the exact short checker path.
2. Document opt-in use, serial execution from other `worktree-state.md` readers, normal-suite separation, and the reason the section does not rely on "latest" ordering.
3. Document the four stable helper summary fields, helper PASS line, and checker PASS line.
4. Add source-only normal-suite assertions for the documentation.
5. Advance the queue to one short-path pending negative-proof PRD for this documentation coverage.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash env/tests/test-lane-claim-doccov-001-negative-proof-output-check.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- `git diff --check`
