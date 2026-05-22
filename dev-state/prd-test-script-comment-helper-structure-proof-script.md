# PRD: Test Script Comment Helper Structure Proof Script

## Goal

Add a small repeatable helper script that automates the `comment_lines` helper-structure negative proof without leaving `env/tests/test.sh` modified.

## Context

`test-script-comment-helper-structure-negative-proof` proved the new structural assertions fail for definition and usage drift, but it relied on manual temporary patches. A repo-local helper should make that proof deterministic and easier to re-run, matching the existing `queue-negative-proof.sh` pattern.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A Bash helper under `env/tests/` runs the helper-definition negative proof against a temporary copy or backup/restore flow and requires the expected assertion failure.
3. The helper also runs the helper-usage negative proof and requires the expected assertion failure.
4. The helper guarantees the real `env/tests/test.sh` is restored or untouched after execution.
5. Evidence records helper output, syntax checks, and a final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a shell linter dependency.
- Do not require external services or API calls.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-proof-script`: add a focused Bash negative-proof helper, verify it catches both expected failures, run the normal suite, record evidence, and create the next PRD handoff.

