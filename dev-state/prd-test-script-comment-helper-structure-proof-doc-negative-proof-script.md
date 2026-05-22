# PRD: Test Script Comment Helper Structure Proof Doc Negative Proof Script

## Goal

Add a repeatable helper script that automates the helper-structure proof documentation negative proof without leaving `dev-state/queue-validation.md` modified.

## Context

`test-script-comment-helper-structure-proof-doc-negative-proof` proved that the new normal-suite documentation assertions fail when a required helper-structure proof term is missing. That proof was manual. A repo-local helper should make the documentation negative proof repeatable, matching the existing queue and test-script helper proof pattern.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A Bash helper under `env/tests/` temporarily changes or removes a required helper-structure proof documentation term.
3. The helper runs `env/tests/test.sh` and requires the expected documentation assertion failure.
4. The helper restores `dev-state/queue-validation.md` before exit.
5. Evidence records helper output, syntax checks, the focused output checker, and a final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior.
- Do not leave `dev-state/queue-validation.md` modified.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-doc-negative-proof-script`: add a focused Bash helper for the documentation negative proof, verify restoration and final suite pass, record evidence, and create the next PRD handoff.

