# Proposal: Lane Claim Doc Coverage 001 Negative Proof

## Goal

Add a short restore-protected helper that proves the `doc-coverage-001` worktree-state documentation assertions fail on intentional drift and restore cleanly.

## References

- PRD: `dev-state/prd-lane-claim-doccov-001-negative-proof.md`
- Queue row: single pending row in `dev-state/work-queue.md`
- Target documentation: `dev-state/worktree-state.md`
- New helper: `env/tests/test-lane-claim-doccov-001-negative-proof.sh`

## File List

- Create `env/tests/test-lane-claim-doccov-001-negative-proof.sh`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-lane-claim-doccov-001-negative-proof.md`
- Create `dev-state/evidence-lane-claim-doccov-001-negative-proof.md`
- Create `dev-state/prd-lane-claim-doccov-001-negative-proof-output-check.md`
- Modify `dev-state/work-queue.md`
- Modify `dev-state/completion-audit.md`

## Non-goals

- Do not run the focused helper from `env/tests/test.sh`.
- Do not make the helper or `env/tests/test.sh` create commits, branches, worktrees, worktree removals, or additional real lane claims.
- Do not edit global skills.

## Implementation Plan

1. Add `env/tests/test-lane-claim-doccov-001-negative-proof.sh` with backup, mutation, failure capture, restore, `cmp` proof, and post-restore normal-suite validation.
2. Mutate the exact `## Doc Coverage 001 Output Checker Documentation Coverage` heading to a distinct broken heading so the normal-suite documentation assertion fails.
3. Emit stable summary fields for negative status, expected failure match, restored match, and post-restore validation.
4. Add source-only normal-suite assertions for the helper path, mutation target, stable output fields, restore behavior, post-restore rerun, final PASS line, and absence of Git/lane mutation commands.
5. Advance the queue to one pending output-check PRD for this helper.

## Test Plan

- `bash -n env/tests/test.sh`
- `bash -n env/tests/test-lane-claim-doccov-001-negative-proof.sh`
- `bash env/tests/test-lane-claim-doccov-001-negative-proof.sh`
- `bash env/tests/test.sh`
- `bash env/tests/queue-negative-proof.sh`
- `bash env/tests/worktree-lane-state-consistency.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- `git diff --check`
