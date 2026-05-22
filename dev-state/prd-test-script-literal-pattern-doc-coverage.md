# PRD: Test Script Literal Pattern Doc Coverage

## Goal

Add a lightweight guard so the safe literal-backtick assertion convention in `env/tests/test.sh` is less likely to be removed accidentally.

## Context

`test-script-literal-backtick-assertions` documented that assertion patterns containing literal Markdown backticks must use single quotes because double quotes trigger Bash command substitution. That convention now lives near the relevant queue-validation assertions, but no structural check confirms the convention note remains present.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A lightweight check verifies that `env/tests/test.sh` still documents the literal-backtick assertion quoting convention.
3. The check does not run external tools beyond the existing Bash/grep-style structural validation.
4. Evidence records a syntax check and final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not introduce a shell linter dependency.
- Do not rewrite the test helper library.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-literal-pattern-doc-coverage`: add a lightweight self-documentation assertion, verify the suite, record evidence, and create the next PRD handoff.

