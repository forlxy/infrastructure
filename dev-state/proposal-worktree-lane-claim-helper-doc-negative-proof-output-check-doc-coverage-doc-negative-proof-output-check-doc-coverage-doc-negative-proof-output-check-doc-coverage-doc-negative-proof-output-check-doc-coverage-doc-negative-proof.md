# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, an opt-in restore-protected negative-proof helper for the newest output-checker documentation coverage block in `dev-state/worktree-state.md`.
- Have the helper back up `dev-state/worktree-state.md`, mutate the newest checker documentation exit-status field, run `env/tests/test.sh`, capture the expected assertion failure, restore through an EXIT trap, prove restoration with `cmp`, and rerun the normal suite after restore.
- Emit stable summary fields for negative exit status, expected failure match, restored match, and post-restore validation.
- Add normal-suite structural assertions for the helper source while keeping the helper itself out of the normal suite runtime path.
- Update evidence, queue, completion audit, and a single next PRD for the helper output contract checker.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not run the restore-protected helper from `env/tests/test.sh`.

## Review Notes

- Self-review focus: the helper must mutate only the newest documentation field, restore `dev-state/worktree-state.md` even on failure, verify restoration with `cmp`, rerun normal suite after restore, emit stable summary fields, and contain no commit, branch, worktree, or lane-claim mutations.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
