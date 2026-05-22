# Proposal: Lane Claim Helper Latest Output Check

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`, an opt-in focused output checker for the newest restore-protected documentation negative-proof helper.
- Have the checker run `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, capture its output, fail loudly with helper output markers on helper failure or missing contract lines, and emit its own stable PASS line.
- Add normal-suite structural assertions for the checker source while keeping the checker itself out of the normal suite runtime path.
- Use short `dev-state` proposal/evidence/next-PRD filenames because the fully expanded generated handoff name exceeds the practical Windows path limit.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not run the focused output checker from `env/tests/test.sh`.

## Review Notes

- Self-review focus: the checker must delegate to the newest restore-protected helper, verify all four stable summary fields plus the helper PASS line, emit the accepted checker PASS line, print helper output on failure, and contain no commit, branch, worktree, or lane-claim mutations.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
