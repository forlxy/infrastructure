# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Selected PRD

`dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`

## Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check`

## Scope

- Add a focused output checker under `env/tests/`.
- The checker runs the restore-protected helper and captures its output.
- `env/tests/test.sh` asserts checker source structure only and does not run it.
- Leave Git worktrees, branches, commits, and real lane claims untouched while `HEAD` is invalid.

## Acceptance Mapping

Requirement | Proposed change
--- | ---
Run helper and capture output | Checker uses `output="$(bash "$HELPER_SCRIPT" 2>&1)"`.
Verify stable helper fields | Checker requires status, expected-failure, restored, post-restore, and helper PASS lines.
Emit checker PASS | Checker prints a final `PASS output contract verified` line.
Normal-suite source assertions | `env/tests/test.sh` checks checker strings without invoking it.

## Review Notes

Self-review before apply: this checker delegates to a restore-protected helper that temporarily mutates `dev-state/worktree-state.md`, so it remains opt-in and must run serially from other `dev-state/worktree-state.md` readers. Independent subagent review remains skipped because current lane rules require a real claim before spawning subagents, and this PRD forbids real lane mutation.

