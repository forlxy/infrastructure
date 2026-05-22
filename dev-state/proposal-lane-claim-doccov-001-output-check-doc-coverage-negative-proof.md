# Proposal: Lane Claim Doc Coverage 001 Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative-proof helper for the short `doc-coverage-001` negative-proof output-check documentation coverage assertions.

## References

- PRD: `dev-state/prd-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Documentation assertion target: `dev-state/worktree-state.md`
- Normal suite: `env/tests/test.sh`

## File List

- Create `env/tests/test-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.sh`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.md`
- Create `dev-state/evidence-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.md`
- Create `dev-state/prd-lane-claim-doccov-001-output-check-doc-coverage-negative-proof-output-check.md`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`

## Non-goals

- Do not run the focused helper from `env/tests/test.sh`.
- Do not create commits, branches, worktrees, worktree removals, or real lane claims from the helper.
- Do not edit global skills.

## Implementation Plan

1. Add a short focused helper that backs up `dev-state/worktree-state.md`.
2. Mutate only the `## Doc Coverage 001 Negative Proof Output Checker Documentation Coverage` heading.
3. Run `env/tests/test.sh` while the heading is broken and capture the expected named failure.
4. Restore the file, prove restoration with `cmp`, rerun `env/tests/test.sh`, and emit stable summary fields plus a final PASS line.
5. Add source-only normal-suite assertions for the helper structure and absence of Git/lane mutation side effects.
6. Advance the queue to one pending output-contract checker PRD for the new helper.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.sh`
- `bash env/tests/test-lane-claim-doccov-001-output-check-doc-coverage-negative-proof.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- `git diff --check`
