# PRD: Test Script Regression Proof

## Goal

Add a focused regression proof for the queue-status validation in `env/tests/test.sh` so future edits do not reintroduce the shell quoting issue found during `queue-status-audit`.

## Context

The queue-status audit added assertions that inspect Markdown table rows containing backticks. The first implementation used double-quoted regex patterns with backticks, which caused shell command substitution during `bash env/tests/test.sh`. The script was fixed by single-quoting those patterns, but the next iteration should verify the regression behavior explicitly.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A lightweight regression check or documented negative proof covers queue rows with Markdown backticks.
3. The proof demonstrates that `env/tests/test.sh` handles the current pending row without shell command substitution errors.
4. Evidence records the command output and inspected file lines.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a full test framework.
- Do not add dependencies.
- Do not change the queue schema unless the regression proof shows the current schema cannot be validated safely.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-regression-proof`: prove the queue validation handles Markdown backticks safely, record evidence, and create the next PRD handoff.

